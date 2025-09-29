----------------------------------------------------------------------------------
-- 
-- Create Date:    14:07:10 04/07/2025 
-- Module Name:    avr_core - Behavioral 
-- Revision 0.01 - File Created
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;
use IEEE.NUMERIC_STD.ALL;

entity avr_core is
	port( mclk, rst: in std_logic;
			res_out: out std_logic_vector(7 downto 0));
end avr_core;

architecture Behavioral of avr_core is

	 constant OP_NOP   : std_logic_vector(5 downto 0) := "000000";
    constant OP_ADD   : std_logic_vector(5 downto 0) := "000001";
    constant OP_ADC   : std_logic_vector(5 downto 0) := "000010";
    constant OP_SUBI  : std_logic_vector(5 downto 0) := "000011";
	 constant OP_EOR	 : std_logic_vector(5 downto 0) := "000100";
	 constant OP_ASR	 : std_logic_vector(5 downto 0) := "000101";
	 constant OP_ADIW	 : std_logic_vector(5 downto 0) := "000110";	 
	 constant OP_SUB   : std_logic_vector(5 downto 0) := "000111";
	 constant OP_AND   : std_logic_vector(5 downto 0) := "001000";
	 constant OP_ANDI  : std_logic_vector(5 downto 0) := "001001";
	 constant OP_OR 	 : std_logic_vector(5 downto 0) := "001010";
	 constant OP_ORI   : std_logic_vector(5 downto 0) := "001011";
	 constant OP_NEG   : std_logic_vector(5 downto 0) := "001100";
	 constant OP_INC   : std_logic_vector(5 downto 0) := "001101";
	 constant OP_DEC   : std_logic_vector(5 downto 0) := "001110";
	 constant OP_MOV   : std_logic_vector(5 downto 0) := "001111";
	 constant OP_BRBS  : std_logic_vector(5 downto 0) := "010000";
	 constant OP_BRBC  : std_logic_vector(5 downto 0) := "010001";
	 constant OP_SBC   : std_logic_vector(5 downto 0) := "010010";
	 constant OP_SBCI  : std_logic_vector(5 downto 0) := "010011";
	 constant OP_SBIW	 : std_logic_vector(5 downto 0) := "010100";	 
	 constant OP_BCLR	 : std_logic_vector(5 downto 0) := "010101";
	 constant OP_BSET	 : std_logic_vector(5 downto 0) := "010110";
	 constant OP_LSR	 : std_logic_vector(5 downto 0) := "010111";
	 constant OP_BST	 : std_logic_vector(5 downto 0) := "011000";
	 constant OP_BLD	 : std_logic_vector(5 downto 0) := "011001";
	 constant OP_CP	 : std_logic_vector(5 downto 0) := "011010";
	 constant OP_CPC	 : std_logic_vector(5 downto 0) := "011011";
	 constant OP_CPI	 : std_logic_vector(5 downto 0) := "011100";
	 constant OP_SWAP	 : std_logic_vector(5 downto 0) := "011101";
	 
	 constant OP_JMP   : std_logic_vector(5 downto 0) := "100000";
	 constant OP_RJMP  : std_logic_vector(5 downto 0) := "100001";
	 constant OP_IJMP  : std_logic_vector(5 downto 0) := "100010";
	 constant OP_LDI   : std_logic_vector(5 downto 0) := "100011";	 
	 constant OP_LDX	 : std_logic_vector(5 downto 0) := "100100";
	 constant OP_LDPX	 : std_logic_vector(5 downto 0) := "100101";
	 constant OP_LDMX	 : std_logic_vector(5 downto 0) := "100110";
	 constant OP_POP	 : std_logic_vector(5 downto 0) := "100111";
	 constant OP_PUSH	 : std_logic_vector(5 downto 0) := "101000";
	 constant OP_LDPY	 : std_logic_vector(5 downto 0) := "101001";
	 constant OP_LDMY	 : std_logic_vector(5 downto 0) := "101010";
	 constant OP_LDQY	 : std_logic_vector(5 downto 0) := "101011";
	 
	 constant OP_LDPZ	 : std_logic_vector(5 downto 0) := "101101";
	 constant OP_LDMZ	 : std_logic_vector(5 downto 0) := "101110";	 
	 constant OP_LDQZ	 : std_logic_vector(5 downto 0) := "101111";	 
	 constant OP_STX	 : std_logic_vector(5 downto 0) := "110000";
 	 constant OP_STPX	 : std_logic_vector(5 downto 0) := "110001";
	 constant OP_STMX	 : std_logic_vector(5 downto 0) := "110010";

 	 constant OP_STPY	 : std_logic_vector(5 downto 0) := "110100";
	 constant OP_STMY	 : std_logic_vector(5 downto 0) := "110101"; 
	 constant OP_STQY	 : std_logic_vector(5 downto 0) := "110110";
 	 constant OP_STPZ	 : std_logic_vector(5 downto 0) := "111000";
	 constant OP_STMZ	 : std_logic_vector(5 downto 0) := "111001"; 
	 constant OP_STQZ	 : std_logic_vector(5 downto 0) := "111010";
	 constant OP_LPM0	 : std_logic_vector(5 downto 0) := "111011";
	 constant OP_LPMD	 : std_logic_vector(5 downto 0) := "111100";
	 constant OP_LPMP	 : std_logic_vector(5 downto 0) := "111101";	
	 
	 constant OP_UNK   : std_logic_vector(5 downto 0) := "111111";

	 type imem_array is array (0 to 63) of std_logic_vector (15 downto 0);
    signal imem : imem_array := (OTHERS => (OTHERS => '0'));
	 
	 type gpr_array is array (0 to 31) of std_logic_vector (7 downto 0);
    signal GPR : gpr_array := (OTHERS => (OTHERS => '0'));	
	 
	 type dmem_array is array (0 to 31) of std_logic_vector (7 downto 0);
    signal dmem : dmem_array := (OTHERS => (OTHERS => '0'));
	 signal dmemaddr			: std_logic_vector(15 downto 0);
	 signal addr 				: std_logic_vector(4 downto 0);
	 signal dmemin 			: std_logic_vector(7 downto 0);	 
	 signal dmemout 			: std_logic_vector(7 downto 0);	 
	 signal ready 				: std_logic;
	 signal memre 				: std_logic;
	 signal memwe 				: std_logic;
	 
	 signal count 				: std_logic_vector(26 downto 0) := (others=>'0');
	 
	 signal pmemaddr			: std_logic_vector(15 downto 0);
	 signal imemdata			: std_logic_vector(7 downto 0);
	 signal paddr 				: std_logic_vector(5 downto 0);
	 signal paddr0				: std_logic;
	 
	 signal PC			 		: std_logic_vector(7 downto 0);
	 signal PC_next	 		: std_logic_vector(7 downto 0);
	 signal PC_inc	 			: std_logic_vector(7 downto 0);
	 signal jump		 		: std_logic_vector(5 downto 0);
	 signal instr  	 		: std_logic_vector(15 downto 0);
	 signal instr_reg  		: std_logic_vector(15 downto 0);
	 signal instr_reg_next  : std_logic_vector(15 downto 0);
	 signal opcode  	 		: std_logic_vector(3 downto 0);
	 signal instr_out 		: std_logic_vector(15 downto 0);

    signal Rd         		: std_logic_vector(4 downto 0);
	 signal Rr         		: std_logic_vector(4 downto 0);
	 signal RDest      		: std_logic_vector(4 downto 0);
    signal K          		: std_logic_vector(7 downto 0);
	 signal SP          		: std_logic_vector(15 downto 0);
	 signal SP_next         : std_logic_vector(15 downto 0);

    signal decoded_op 		: std_logic_vector(5 downto 0);
	 signal sbits 	 			: std_logic_vector(7 downto 0);
	 signal sreg 				: std_logic_vector(7 downto 0);
	 

    signal Rdd        		: std_logic_vector(7 downto 0);
    signal Rrd         		: std_logic_vector(7 downto 0);
	 signal RMd         		: std_logic_vector(7 downto 0); 
	 signal rfdatain    		: std_logic_vector(15 downto 0);
	 signal sel_rfdatain 	: std_logic;
	

	 signal op 					: std_logic_vector(5 downto 0);
	 signal oper1 				: std_logic_vector(7 downto 0);
	 signal oper1m				: std_logic_vector(7 downto 0); --ADIW
	 signal oper2 				: std_logic_vector(7 downto 0); --ADIW
	 signal oper2ext 			: std_logic_vector(7 downto 0);	 
	 signal result 			: std_logic_vector(15 downto 0);
	 signal carry 				: std_logic;
	 signal sel_br 		   : std_logic;
	 signal sel_jmp 		   : std_logic;
	 signal sel_jump 		   : std_logic;
	 signal sel_branch		: std_logic_vector(1 downto 0);
	 signal branch_sel 		: std_logic_vector(2 downto 0);
	 signal sel_ld 			: std_logic_vector(3 downto 0); -- 0100 -> x; 1000 -> y; 1100 -> z;
	 signal sreg_sel 			: std_logic_vector(2 downto 0); -- sbits(sreg_sel) set/clr
	 signal sel_oper1 		: std_logic;
	 signal sel_oper2 		: std_logic;
	 signal sel_oper1_PC 	: std_logic;
	 signal sel_lpm		 	: std_logic;
	 signal sel_stack		 	: std_logic_vector(1 downto 0);
	 

	 signal rwe 				: std_logic;
	 signal rwew 				: std_logic;
	 signal rwem			   : std_logic;
	 signal clk					: std_logic;

begin										  -- inst|  regs   |	       opcode 
	imem(0) <= "0010011100010001";  -- EOR  R17, R17 	0010 01rd dddd rrrr	(CLR R17)
	imem(1) <= "1110000000010100";  -- LDI  R17, 4	 	1110 KKKK dddd KKKK
	imem(2) <= "0001100100010011";  -- SUB  R17, R3  	0001 10rd dddd rrrr
	imem(3) <= "1111001111110000";  -- BRCS -2		 	1111 00kk kkkk k000
	imem(4) <= "0000111000100001";  -- ADD  R2, R17	 	0000 11rd dddd rrrr
	imem(5) <= "1111001111100001";  -- BREQ -4			1111 00kk kkkk k001	
	imem(6) <= "0101111000011100";  -- SUBI R17 -20		0101 KKKK dddd KKKK
	imem(7) <= "1111011111100000";  -- BRCC -4			1111 01kk kkkk k000
	imem(8) <= "0001111000010001";  -- ADC  R1, R17		0001 11rd dddd rrrr
	imem(9) <= "0010011111111111";  -- CLR  R31     	0010 01dd dddd dddd
	imem(10)<= "1110000011100100";  -- LDI  R30, 4  	1110 kkkk dddd kkkk
	imem(11)<= "1001001000011111";  -- PUSH R1	   	1001 001d dddd 1111
	imem(12)<= "1001011000110001";  -- ADIW Z, 1 		1001 0110 KKdd KKKK
	imem(13)<= "1001010000011000";  -- BSET ZERO 		1001 0100 0sss 1000
	imem(14)<= "0111000000011111";  -- ANDI R1, 15		0111 KKKK dddd KKKK
	imem(15)<= "0110000000111110";  -- ORI  R3, 14		0110 KKKK dddd KKKK
	imem(16)<= "1001010000110011";  -- INC  R3			1001 010d dddd 0011
	imem(17)<= "0010011101111011";  -- CLR  R27     	0010 01dd dddd dddd
	imem(18)<= "1110000010100100";  -- LDI  R26, 4  	1110 kkkk dddd kkkk
	imem(19)<= "1001000000111111";  -- POP  R3      	1001 000d dddd 1111
	imem(20)<= "0010010000100011";  -- EOR  R2, R3		0010 01rd dddd rrrr
	imem(21)<= "1001010000100110";  -- LSR  R2  			1001 010d dddd 0110
	imem(22)<= "1001010000100101";  -- ASR  R2  			1001 010d dddd 0101
	imem(23)<= "1001010000011100";  -- JMP  	 			1001 010k kkkk 110k
	imem(24)<= "0000000000001010";  --						kkkk kkkk kkkk kkkk
	
	
	process (mclk) --DIV
	begin
		if (mclk='1' and mclk'event) then
			count <= count + 1;
		end if;
	end process;
	
	clk <= count(26);  --26 - 0
	
	PC_next <= result(7 downto 0) when (sel_br = '1' and sel_jmp = '0') else
				  (K(5 downto 0) & instr(1 downto 0)) - 1 when (sel_br = '0' and sel_jmp = '1') else
				  PC when (    sel_ld = "0011" -- LDP Rd, Z+ 
								or	sel_ld = "0101" -- LD Rd, X+/ST Rd, X+ 
								or sel_ld = "1001" -- LD Rd, Y+/ST Rd, Y+
								or sel_ld = "1101" -- LD Rd, Z+/ST Rd, Z+ 
								or sel_ld = "0110" -- LD Rd, -X
								or sel_ld = "1010" -- LD Rd, -Y
								or sel_ld = "1110" -- LD Rd, -Z
								or sel_ld = "0100" -- ST Rd, -X
								or sel_ld = "1000" -- ST Rd, -Y
								or sel_ld = "1100" -- ST Rd, -Z
								) else
				  PC_inc;
	
   process(clk)			--PC
	begin
		if (rst = '1') then
			PC <= (OTHERS => '0');
		elsif rising_edge(clk) then
			PC <= PC_next;						
		end if;
	end process;	
	 
	process(PC)
	begin
	PC_inc <= PC + 1;
	end process;
	
	process (clk) 
   begin
		if rising_edge(clk) then
			pmemaddr <= result;
		end if;
	end process;
	
	process(clk)			--Stack Pointer
	begin
		if (rst = '1') then
			SP <= (OTHERS => '1');
		elsif rising_edge(clk) then
			SP <= SP_next;
	 	 end if;
	end process;
	
	SP_next <= result when (sel_stack = "01" or sel_stack = "10") else
				  SP;
	
	process (clk, PC, pmemaddr)      	--INSTRUCTION MEMORY
   begin
			paddr <= pmemaddr(6 downto 1);	
			paddr0 <= pmemaddr(0);
			instr <= imem(to_integer(unsigned(PC)));
			instr_out <= imem(to_integer(unsigned(paddr)));
   end process;	
	
	imemdata <= instr_out(15 downto 8) when paddr0 = '1' else
					instr_out(7 downto 0);
	
	sel_br <= (sel_branch(0) and sreg(to_integer(unsigned(branch_sel))))or (sel_branch(1) and not sreg(to_integer(unsigned(branch_sel)))) or sel_jump;
			
	instr_reg_next	<= "0000000000000000" when (sel_br = '1' or sel_jmp = '1') else
							"1001011000110001" when (sel_ld = "0011") else --LPM Rd, Z+ call ADIW R31:R30, 1
							"1001011000010001" when (sel_ld = "0101") else --LD Rd, X+/ST Rd, X+ call ADIW R27:R26, 1
							"1001011000100001" when (sel_ld = "1001") else --LD Rd, Y+/ST Rd, Y+ call ADIW R29:R28, 1
							"1001011000110001" when (sel_ld = "1101") else --LD Rd, Z+/ST Rd, Z+ call ADIW R31:R30, 1
							"1001000" & RDest & "1100" when (sel_ld = "0110" ) else -- LD Rd, -X call LD Rd, X
							"1000000" & RDest & "1000" when (sel_ld = "1010" ) else -- LD Rd, -Y call LD Rd, Y+0
							"1000000" & RDest & "0000" when (sel_ld = "1110" ) else -- LD Rd, -Z call LD Rd, Z+0
							"1001001" & RDest & "1100" when (sel_ld = "0100" ) else -- ST Rd, -X call ST Rd, X
							"1000001" & RDest & "1000" when (sel_ld = "1000" ) else -- ST Rd, -Y call ST Rd, Y+0
							"1000001" & RDest & "0000" when (sel_ld = "1100" ) else -- ST Rd, -Z call ST Rd, Z+0
							instr;
	
	process (clk)     	--IR
   begin
		if (rst = '1') then
			instr_reg <= (OTHERS => '0');
		elsif rising_edge(clk) then 
			instr_reg <= instr_reg_next;
		end if;
	end process;
	
	process(instr_reg) 	--DECODER	
	begin
		Rd        <= (others => '0');
      Rr        <= (others => '0');
		RDest     <= (others => '0');		
      K         <= (others => '0');
		sreg_sel	 <= (others => '0');
      decoded_op <= OP_UNK;
		
		if (instr_reg(15 downto 10) = "000000") then			-- NOP: 0000 0000 0000 0000
			decoded_op <= OP_NOP; 	
			
	   elsif instr_reg(15 downto 10) = "000011" then   	-- ADD: 0000 11rd dddd rrrr  -and LSL: ADD(Rd,Rd)
			decoded_op <= OP_ADD;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			Rr <= instr_reg(9) & instr_reg(3 downto 0);  
			
	   elsif instr_reg(15 downto 10) = "000111" then   	-- ADC: 0001 11rd dddd rrrr
			decoded_op <= OP_ADC;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			Rr <= instr_reg(9) & instr_reg(3 downto 0);
			
		elsif instr_reg(15 downto 12) = "0101" then			-- SUBI: 0101 kkkk dddd kkkk
			decoded_op <= OP_SUBI;
			RDest <= "1" & instr_reg(7 downto 4); 	
			Rd <= "1" & instr_reg(7 downto 4); 					-- dddd + 16
			K <= instr_reg(11 downto 8) & instr_reg(3 downto 0);	
			
		elsif instr_reg(15 downto 10) = "001001" then   	-- EOR: 0010 01rd dddd rrrr --and CLR (Rr = Rd)
			decoded_op <= OP_EOR;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			Rr <= instr_reg(9) & instr_reg(3 downto 0);		
			
		elsif (instr_reg(15 downto 8) = "10010110") then	-- ADIW: 1001 0110 KKdd KKKK
			decoded_op <= OP_ADIW;
			RDest <= "11"&instr_reg(5 downto 4)&'0';
			Rd <= "11"&instr_reg(5 downto 4)&'1';
			Rr <= "11"&instr_reg(5 downto 4)&'0';
			K <= "00" & instr_reg(7 downto 6) & instr_reg(3 downto 0);
			
		elsif (instr_reg(15 downto 9) = "1001010" and instr_reg(3 downto 0) = "0101") then	-- ASR: 1001 010d dddd 0101
			decoded_op <= OP_ASR;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			
		elsif instr_reg(15 downto 10) = "000110" then		-- SUB: 0001 10rd dddd rrrr
			decoded_op <= OP_SUB;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4); 					
			Rr <= instr_reg(9) & instr_reg(3 downto 0);
			
		elsif instr_reg(15 downto 10) = "001000" then		-- AND: 0010 00rd dddd rrrr
			decoded_op <= OP_AND;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4); 					
			Rr <= instr_reg(9) & instr_reg(3 downto 0);
			
		elsif instr_reg(15 downto 12) = "0111" then			-- ANDI: 0111 kkkk dddd kkkk
			decoded_op <= OP_ANDI;
			RDest <= "0" & instr_reg(7 downto 4); 	
			Rd <= "0" & instr_reg(7 downto 4); 					
			K <= instr_reg(11 downto 8) & instr_reg(3 downto 0);
			
		elsif instr_reg(15 downto 10) = "001010" then		-- OR: 0010 10rd dddd rrrr
			decoded_op <= OP_OR;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4); 					
			Rr <= instr_reg(9) & instr_reg(3 downto 0);
			
		elsif instr_reg(15 downto 12) = "0110" then			-- ORI: 0110 kkkk dddd kkkk
			decoded_op <= OP_ORI;
			RDest <= "0" & instr_reg(7 downto 4); 	
			Rd <= "0" & instr_reg(7 downto 4); 					
			K <= instr_reg(11 downto 8) & instr_reg(3 downto 0);

		elsif (instr_reg(15 downto 9) = "1001010" and instr_reg(3 downto 0) = "0001") then	-- NEG: 1001 010d dddd 0001
			decoded_op <= OP_NEG;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4); 		

		elsif (instr_reg(15 downto 9) = "1001010" and instr_reg(3 downto 0) = "0011") then	-- INC: 1001 010d dddd 0011
			decoded_op <= OP_INC;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4); 
			
		elsif (instr_reg(15 downto 9) = "1001010" and instr_reg(3 downto 0) = "1010") then	-- DEC: 1001 010d dddd 1010
			decoded_op <= OP_DEC;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4); 	
			
		elsif instr_reg(15 downto 10) = "001011" then		-- MOV: 0010 11rd dddd rrrr
			decoded_op <= OP_MOV;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4); 					
			Rr <= instr_reg(9) & instr_reg(3 downto 0);		
					
		elsif (instr_reg(15 downto 10) = "111100") then	-- BRBS: 1111 00kk kkkk ksss  -- and BRxS
			decoded_op <= OP_BRBS; 	
			K <= instr_reg(9) & instr_reg(9 downto 3);
			branch_sel <= instr_reg(2 downto 0);
			
		elsif (instr_reg(15 downto 10) = "111101") then	-- BRBC: 1111 01kk kkkk ksss  -- and BRxC
			decoded_op <= OP_BRBC; 	
			K <= instr_reg(9) & instr_reg(9 downto 3);
			branch_sel <= instr_reg(2 downto 0);
			
		elsif instr_reg(15 downto 10) = "000010" then   	-- SBC: 0000 10rd dddd rrrr
			decoded_op <= OP_SBC;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			Rr <= instr_reg(9) & instr_reg(3 downto 0);
			
		elsif instr_reg(15 downto 12) = "0100" then			-- SBCI: 0100 KKKK dddd KKKK
			decoded_op <= OP_SBCI;
			RDest <= "1" & instr_reg(7 downto 4); 	
			Rd <= "1" & instr_reg(7 downto 4); 					-- dddd + 16
			K <= instr_reg(11 downto 8) & instr_reg(3 downto 0);
			
		elsif (instr_reg(15 downto 8) = "10010111") then	--SBIW: 1001 0111 KKdd KKKK
			decoded_op <= OP_SBIW;
			RDest <= "11"&instr_reg(5 downto 4)&'0';
			Rd <= "11"&instr_reg(5 downto 4)&'1';
			Rr <= "11"&instr_reg(5 downto 4)&'0';
			K <= (7 downto 6 => instr_reg(7)) & instr_reg(7 downto 6) & instr_reg(3 downto 0);
			
		elsif (instr_reg(15 downto 7) = "100101001" and instr_reg(3 downto 0) = "1000") then	-- BCLR: 1001 0100 1sss 1000
			decoded_op <= OP_BCLR; 	
			sreg_sel <= instr_reg(6 downto 4);
			
		elsif (instr_reg(15 downto 7) = "100101000" and instr_reg(3 downto 0) = "1000") then	-- BSET: 1001 0100 0sss 1000
			decoded_op <= OP_BSET; 	
			sreg_sel <= instr_reg(6 downto 4);			
							
		elsif (instr_reg(15 downto 9) = "1111101" and instr_reg(3) = '0') then	-- BST 1111 101d dddd 0bbb
			decoded_op <= OP_BST;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			sreg_sel <=  instr_reg(2 downto 0);
			
		elsif (instr_reg(15 downto 9) = "1111100" and instr_reg(3) = '0') then	-- BLD 1111 100d dddd 0bbb
			decoded_op <= OP_BLD;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			sreg_sel <=  instr_reg(2 downto 0);
			
		elsif (instr_reg(15 downto 10) = "000101") then	-- CP 0001 01rd dddd rrrr
			decoded_op <= OP_CP;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			Rr <= instr_reg(9) & instr_reg(3 downto 0);	
			
		elsif (instr_reg(15 downto 10) = "000001") then	-- CPC 0000 01rd dddd rrrr
			decoded_op <= OP_CPC;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
			Rr <= instr_reg(9) & instr_reg(3 downto 0);
			
		elsif (instr_reg(15 downto 12) = "0011") then	-- CPI 0011 KKKK dddd KKKK
			decoded_op <= OP_CPI;
			RDest <= "1" & instr_reg(7 downto 4); 
			Rd <= "1" & instr_reg(7 downto 4); 				-- dddd + 16
			K <= instr_reg(11 downto 8) & instr_reg(3 downto 0);
			
		elsif (instr_reg(15 downto 9) = "1001010" and instr_reg(3 downto 0) = "0010") then	-- SWAP 1001 010d dddd 0010
			decoded_op <= OP_SWAP;
			RDest <= instr_reg(8 downto 4); 
			Rd <= instr_reg(8 downto 4);
						
		elsif (instr_reg(15 downto 9) = "1001010" and instr_reg(3 downto 1) = "110") then	-- JMP: 1001 010k kkkk 110k
			decoded_op <= OP_JMP; 	
			K <= (7 downto 6 => instr_reg(8)) & instr_reg(8 downto 4) & instr_reg(0);	
			
		elsif (instr_reg(15 downto 12) = "1100") then													-- RJMP: 1100 kkkk kkkk kkkk
			decoded_op <= OP_RJMP; 	
			K <= instr_reg(7 downto 0);	
			
		elsif (instr_reg(15 downto 0) = "1001010000001001") then										-- IJMP: 1001 0100 0000 1001
			decoded_op <= OP_IJMP; 	
			RDest <= "11110"; --30 	
			Rd <= "11110"; --30					
			Rr <= "11111";	--31
			
		elsif instr_reg(15 downto 12) = "1110" then														-- LDI: 1110 kkkk dddd kkkk
			decoded_op <= OP_LDI;
			RDest <= "1" & instr_reg(7 downto 4); 	
			Rd <= "1" & instr_reg(7 downto 4); 										-- dddd + 16
			K <= instr_reg(11 downto 8) & instr_reg(3 downto 0);
			
		elsif (instr_reg(15 downto 9) = "1001000" and instr_reg(3 downto 0) = "1100") then	-- LD Rd, X: 1001 000d dddd 1100
			decoded_op <= OP_LDX;
			RDest <= instr_reg(8 downto 4); 	
			K <= "00000000";	
			Rd <= "11011"; --27
			Rr <= "11010"; --26
				
		elsif (instr_reg(15 downto 9) = "1001000" and  instr_reg(3 downto 0) = "1101") then	-- LD Rd, X+: 1001 000d dddd 1101 
			decoded_op <= OP_LDPX;
			RDest <= instr_reg(8 downto 4); 
			K <= "00000000";		
			Rd <= "11011"; --27
			Rr <= "11010";	--26	
			
		elsif (instr_reg(15 downto 9) = "1001000" and  instr_reg(3 downto 0) = "1110") then	-- LD Rd, -X: 1001 000d dddd 1110 
			decoded_op <= OP_LDMX;
			RDest <= instr_reg(8 downto 4);
			K <= "00000001";		
			Rd <= "11011"; --27
			Rr <= "11010";	--26	
			
		elsif (instr_reg(15 downto 9) = "1001000" and instr_reg(3 downto 0) = "1111") then	-- POP Rd(SP): 1001 000d dddd 1111
			decoded_op <= OP_POP;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4);
						
		elsif (instr_reg(15 downto 9) = "1001001" and instr_reg(3 downto 0) = "1111") then	-- PUSH Rd, X: 1001 001d dddd 1111
			decoded_op <= OP_PUSH;
			RDest <= instr_reg(8 downto 4); 	
			Rd <= instr_reg(8 downto 4); 	
						
		elsif (instr_reg(15 downto 9) = "1001000" and  instr_reg(3 downto 0) = "1001") then	-- LD Rd, Y+: 1001 000d dddd 1001 
			decoded_op <= OP_LDPY;
			RDest <= instr_reg(8 downto 4); 	
			K <= "00000000";		
			Rd <= "11101"; --29
			Rr <= "11100";	--28	
			
		elsif (instr_reg(15 downto 9) = "1001000" and  instr_reg(3 downto 0) = "1010") then	-- LD Rd, -Y: 1001 000d dddd 1010 
			decoded_op <= OP_LDMY;
			RDest <= instr_reg(8 downto 4); 	
			K <= "00000001";	-- q=1						
			Rd <= "11101"; --29
			Rr <= "11100";	--28			
			
		elsif (instr_reg(15 downto 14) = "10" and  instr_reg(12) = '0' and instr_reg(9) = '0' and instr_reg(3) = '1') then	-- LD Rd, Y+q: 10q0 qq0d dddd 1qqq
			decoded_op <= OP_LDQY;
			RDest <= instr_reg(8 downto 4);
			K <= "00" & instr_reg(13) & instr_reg(11 downto 10) & instr_reg(2 downto 0); --q
			Rd <= "11101"; --29
			Rr <= "11100";	--28				
		
		elsif (instr_reg(15 downto 9) = "1001000" and  instr_reg(3 downto 0) = "0001") then	-- LD Rd, Z+: 1001 000d dddd 0001 
			decoded_op <= OP_LDPZ;
			RDest <= instr_reg(8 downto 4); 
			K <= "00000000";
			Rd <= "11111"; --31
			Rr <= "11110";	--30
			
		elsif (instr_reg(15 downto 9) = "1001000" and  instr_reg(3 downto 0) = "0010") then	-- LD Rd, -Z: 1001 000d dddd 0010 
			decoded_op <= OP_LDMZ;
			RDest <= instr_reg(8 downto 4); 	
			K <= "00000001";	-- q=1						
			Rd <= "11111"; --31
			Rr <= "11110";	--30				
						
		elsif (instr_reg(15 downto 14) = "10" and  instr_reg(12) = '0' and instr_reg(9) = '0' and instr_reg(3) = '0') then	-- LD Rd, Z+q: 10q0 qq0d dddd 0qqq
			decoded_op <= OP_LDQZ;
			RDest <= instr_reg(8 downto 4);
			K <= "00" & instr_reg(13) & instr_reg(11 downto 10) & instr_reg(2 downto 0); --q
			Rd <= "11111"; --31
			Rr <= "11110";	--30	
			
		elsif (instr_reg(15 downto 9) = "010111" and instr_reg(3 downto 0) = "0110") then	-- LSR 1001 010d dddd 0110
			decoded_op <= OP_LSR;
			RDest <= instr_reg(8 downto 4);
			Rd <= instr_reg(8 downto 4);
					
		elsif (instr_reg(15 downto 9) = "1001001" and instr_reg(3 downto 0) = "1100") then	-- ST Rr, X: 1001 001r rrrr 1100
			decoded_op <= OP_STX;
			RDest <= instr_reg(8 downto 4);
			K <= "00000000";
			Rd <= "11011"; --27
			Rr <= "11010"; --26
				
		elsif (instr_reg(15 downto 9) = "1001001" and  instr_reg(3 downto 0) = "1101") then	-- ST Rr, X+: 1001 001r rrrr 1101 
			decoded_op <= OP_STPX;
			RDest <= instr_reg(8 downto 4);
			K <= "00000000";
			Rd <= "11011"; --27
			Rr <= "11010";	--26	
			
		elsif (instr_reg(15 downto 9) = "1001001" and  instr_reg(3 downto 0) = "1110") then	-- ST Rr, -X: 1001 001r rrrr 1110 
			decoded_op <= OP_STMX;
			RDest <= instr_reg(8 downto 4); 	
			K <= "00000001";							
			Rd <= "11011"; --27
			Rr <= "11010";	--26		
			
		elsif (instr_reg(15 downto 9) = "1001001" and  instr_reg(3 downto 0) = "1001") then	-- ST Rr, Y+: 1001 001r rrrr 1001  
			decoded_op <= OP_STPY;
			RDest <= instr_reg(8 downto 4);
			K <= "00000000";		
			Rd <= "11101"; --29
			Rr <= "11100";	--28	
			
		elsif (instr_reg(15 downto 9) = "1001001" and  instr_reg(3 downto 0) = "1010") then	-- ST Rr, -Y: 1001 001r rrrr 1010  
			decoded_op <= OP_STMY;
			RDest <= instr_reg(8 downto 4); 		
			K <= "00000001";	-- q = -1
			Rd <= "11101"; --29
			Rr <= "11100";	--28					
			
		elsif (instr_reg(15 downto 14) = "10" and  instr_reg(12) = '0' and instr_reg(9) = '1' and instr_reg(3) = '1') then	-- ST Rr, Y+q: 10q0 qq1r rrrr 1qqq 
			decoded_op <= OP_STQY;
			RDest <= instr_reg(8 downto 4);
			K <= "00" & instr_reg(13) & instr_reg(11 downto 10) & instr_reg(2 downto 0); --q
			Rd <= "11101"; --29
			Rr <= "11100";	--28				
			
		elsif (instr_reg(15 downto 9) = "1001001" and  instr_reg(3 downto 0) = "0001") then	-- ST Rr, Z+: 1001 001r rrrr 0001 
			decoded_op <= OP_STPZ;
			RDest <= instr_reg(8 downto 4);
			K <= "00000000";		
			Rd <= "11111"; --31
			Rr <= "11110";	--30	
			
		elsif (instr_reg(15 downto 9) = "1001001" and  instr_reg(3 downto 0) = "0010") then	-- ST Rr, -Z: 1001 001r rrrr 0010 
			decoded_op <= OP_STMZ;
			RDest <= instr_reg(8 downto 4); 		
			K <= "00000001";	-- q = 1							
			Rd <= "11111"; --31
			Rr <= "11110";	--30					
			
		elsif (instr_reg(15 downto 14) = "10" and  instr_reg(12) = '0' and instr_reg(9) = '1' and instr_reg(3) = '0') then	-- ST Rr, Z+q: 10q0 qq1r rrrr 0qqq 
			decoded_op <= OP_STQZ;
			RDest <= instr_reg(8 downto 4);
			K <= "00" & instr_reg(13) & instr_reg(11 downto 10) & instr_reg(2 downto 0); --q
			Rd <= "11111"; --31
			Rr <= "11110";	--30
			
		elsif (instr_reg(15 downto 0) = "1001010111001000") then	-- LPM: 1001 0101 1100 1000
			decoded_op <= OP_LPM0;
			RDest <= "00000"; 	
			K <= "00000000";	
			Rd <= "11111"; --31
			Rr <= "11110"; --30
			
		elsif (instr_reg(15 downto 9) = "1001000" and instr_reg(3 downto 0) = "0100") then	-- LPM Rd, Z: 1001 000d dddd 0100
			decoded_op <= OP_LPMD;
			RDest <= instr_reg(8 downto 4); 	
			K <= "00000000";	
			Rd <= "11111"; --31
			Rr <= "11110"; --30
			
		elsif (instr_reg(15 downto 9) = "1001000" and  instr_reg(3 downto 0) = "0101") then	-- LPM Rd, Z+: 1001 000d dddd 0101 
			decoded_op <= OP_LPMP;
			RDest <= instr_reg(8 downto 4); 
			K <= "00000000";		
			Rd <= "11111"; --31
			Rr <= "11110";	--30
	   else		  
			decoded_op <= OP_UNK;
			
	   end if;
	end process;
	
	--Control
process(decoded_op, sreg) is
	begin
	
		case(decoded_op) is
			when OP_NOP =>
				op <= "000000";
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0';
				sel_jmp <= '0';
				sel_jump <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_ADD =>
				op <= "000001";
			   sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_ADC =>
				op <= "000010";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_SUBI =>
				op <= "000011";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';				
			when OP_EOR =>
				op <= "000100";
			   sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_ASR =>
				op <= "000101";
			   sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";  
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';				
			when OP_ADIW => -- !
				op <= "000110";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
				rwe <= '0';
				rwew <= '1';
				memwe <= '0';
			when OP_SUB =>
				op <= "000111";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				memre <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_AND =>
				op <= "001000";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_ANDI =>
				op <= "001001";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_OR =>
				op <= "001010";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_ORI =>
				op <= "001011";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_NEG =>
				op <= "001100";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_INC =>
				op <= "001101";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_DEC =>
				op <= "001110";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_MOV =>
				op <= "001111";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_BRBS =>
				op <= "010000";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '1';
				sel_rfdatain <= '0';
				sel_branch <= "01";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
			when OP_BRBC =>
				op <= "010001";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '1';
				sel_rfdatain <= '0';
				sel_branch <= "10";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
			when OP_SBC =>
				op <= "010010";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_SBCI =>
				op <= "010011";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_SBIW =>
				op <= "010100";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
				rwe <= '0';
				rwew <= '1';
				memre <= '0';
				memwe <= '0';	
			when OP_BCLR =>
				op <= "010101";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';		
			when OP_BSET =>
				op <= "010110";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_BST =>
				op <= "011000";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';	
			when OP_BLD =>
				op <= "011001";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_CP =>
				op <= "000111";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				memre <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '0';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_CPC =>
				op <= "010010";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '0';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_CPI =>
				op <= "000011";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '0';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';	
			when OP_SWAP =>
				op <= "011101";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';									
			when OP_JMP =>
				op <= "100000";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '1';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				sel_jmp <= '1';
				memre <= '0';
				memwe <= '0';
			when OP_RJMP =>
				op <= "100001";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '1';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				sel_jump <= '1';
				memre <= '0';
				memwe <= '0';
			when OP_IJMP =>
				op <= "100010";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				sel_jump <= '1';
				memre <= '0';
				memwe <= '0';
			when OP_LDI =>
				op <= "100011";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";  
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';				
			when OP_LDX =>
				op <= "101111"; -- for ADIW operation without carry
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';
			when OP_LDPX =>
				op <= "101111"; -- for ADIW operation without carry
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_branch <= "00";
				sel_ld <= "0101";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';			
			when OP_LDMX =>
				op <= "010100"; -- for SBIW operation
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0110";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memre <= '0';
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				rwem <= '1'; -- regs file write enable signal for pre-decrement load
			when OP_POP =>
				op <= "100111"; 
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "10";
				sel_lpm <= '0';
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';
			when OP_PUSH =>
				op <= "101000";
				sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "01";
				sel_lpm <= '0';
				memwe <= '1';
				rwe <= '0';
				rwew <= '0';
				rwem <= '0';
			when OP_LDPY =>
				op <= "101111"; -- for ADIW operation without carry
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_branch <= "00";
				sel_ld <= "1001";
				sel_stack <= "00";  
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';	
			when OP_LDMY =>
				op <= "010100"; -- for ALU operation SBIW (forming memory address) 
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "1010";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				rwem <= '1'; -- regs file write enable signal for pre-decrement load
			when OP_LDQY =>
				op <= "101111"; -- for ADIW operation without carry
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";  
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';			
			when OP_LDPZ =>
				op <= "101111"; -- for ADIW operation without carry
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_branch <= "00";
				sel_ld <= "1101";
				sel_stack <= "00";  
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';		
			when OP_LDMZ =>
				op <= "010100"; -- for ALU operation SBIW (forming memory address)
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "1110";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				rwem <= '1'; -- regs file write enable signal for pre-decrement load
			when OP_LDQZ =>
				op <= "101111"; -- for ADIW operation without carry
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';	
				rwem <= '0';		
			when OP_STX =>
				op <= "101111"; -- for ALU operation ADIW without carry (forming memory address)
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '1';
				rwe <= '0';
				rwew <= '0';
				rwem <= '0';
			when OP_STPX =>
				op <= "101111"; -- for ALU operation ADIW without carry (forming memory address)
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0101";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '1';
				rwe <= '0';
				rwew <= '0';
				rwem <= '0';
			when OP_STMX =>
				op <= "010100"; -- for ALU operation SBIW (forming memory address) 
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0100";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				rwem <= '1'; -- regs file write enable signal for pre-decrement store
			when OP_STPY =>
				op <= "101111"; -- for ALU operation ADIW without carry (forming memory address)
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "1001";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '1';
				rwe <= '0';
				rwew <= '0';
				rwem <= '0';
			when OP_STMY =>
				op <= "010100";  -- for ALU operation SBIW (forming memory address) 
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "1000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				rwem <= '1'; -- regs file write enable signal for pre-decrement store
			when OP_STQY =>
				op <= "101111"; -- for ALU operation ADIW without carry (forming memory address)
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '1';
				rwe <= '0';
				rwew <= '0';
				rwem <= '0';				
			when OP_STPZ =>
				op <= "101111"; -- for ALU operation ADIW without carry (forming memory address)
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "1101";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '1';
				rwe <= '0';
				rwew <= '0';
				rwem <= '0';
			when OP_STMZ =>
				op <= "010100"; -- for ALU operation SBIW (forming memory address)
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "1100";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '0';
				rwe <= '0';
				rwew <= '0';
				rwem <= '1'; -- regs file write enable signal for pre-decrement store
			when OP_STQZ =>
				op <= "101111"; -- for ALU operation ADIW without carry (forming memory address)
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				memwe <= '1';
				rwe <= '0';
				rwew <= '0';
				rwem <= '0';				
			when OP_LSR =>
				op <= "010111";
			   sel_oper1 <= '0';
				sel_oper2 <= '0';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '0';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				sel_lpm <= '0'; 
				carry <= sreg(0);
				rwe <= '1';
				rwew <= '0';
				memre <= '0';
				memwe <= '0';
			when OP_LPM0 =>
				op <= "111011"; 
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_lpm <= '1';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';
			when OP_LPMD =>
				op <= "111011";
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_lpm <= '1';
				sel_branch <= "00";
				sel_ld <= "0000";
				sel_stack <= "00";   
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';
			when OP_LPMP =>
				op <= "111011"; 
				sel_oper1 <= '0';
				sel_oper2 <= '1';
				sel_oper1_PC <= '0';
				sel_rfdatain <= '1';
				sel_lpm <= '1';
				sel_branch <= "00";
				sel_ld <= "0011";
				sel_stack <= "00";   
				memwe <= '0';
				rwe <= '1';
				rwew <= '0';
				rwem <= '0';				
			when others =>
				
		end case;
end process;

	process (clk, rst, rwe, RDest, Rd, Rr, rfdatain)	--GPR
   begin			
	      Rdd <= GPR(to_integer(unsigned(Rd)));
			Rrd <= GPR(to_integer(unsigned(Rr)));
			RMd <= GPR(to_integer(unsigned(RDest))); -- reg value to store in mem
			
		if (rst = '1') then
			GPR(1)  <= "00000000";
			GPR(2)  <= "00001100";
			GPR(3)  <= "00001000";
			GPR(17) <= "00000000";
			GPR(28) <= "00001001";			
			GPR(30) <= "00000100";
			
	   elsif (clk'event and clk = '1') then
			if rwe = '1' then
				GPR(to_integer(unsigned(RDest))) <= rfdatain(7 downto 0);
			elsif rwew = '1' then
				GPR(to_integer(unsigned(RDest))) <= rfdatain(7 downto 0);
				GPR(to_integer(unsigned(RDest(4 downto 1)&'1'))) <= rfdatain(15 downto 8);
			elsif rwem = '1' then
				GPR(to_integer(unsigned(Rr))) <= rfdatain(7 downto 0);
				GPR(to_integer(unsigned(Rd))) <= rfdatain(15 downto 8);
			end if;
	  	end if;
   end process;  
		
	process (clk) 			--STATUS REG
   begin
		if (rst = '1') then
			sreg <= (OTHERS => '0');
		elsif rising_edge(clk) then 
			sreg <= sbits;
		end if;
	end process;	

--ALU
process (op, oper1, oper2, oper1m, oper2ext, carry, sreg_sel) is
	begin	
		result <= (OTHERS => '0');
		case(op) is
			when "000000" => --NOP			
				result(7 downto 0) <= "00000000";
			when "000001" => -- ADD
				result(7 downto 0) <= oper1 + oper2;
			when "000010" => --ADC
				result(7 downto 0) <= oper1 + oper2 + carry;
			when "000100" => --EOR
				result(7 downto 0) <= oper1 xor oper2;
			when "000011" => --SUBI
				result(7 downto 0) <= oper1 - oper2;
			when "000101" => --ASR
				result(7 downto 0) <= oper1(7) & '0' & oper1(6 downto 1); 	
			when "000110" => --ADIW
				result<= (oper1 & oper1m) + (oper2ext & oper2);					
			when "101111" => --ADIW without carry for LD Rd, X; LD Rd, Y+q; LD Rd, Z+q; ST Rd, X; ST Rd, Y+q; ST Rd, Z+q
				result<= (oper1 & oper1m) + (oper2ext & oper2);	
			when "000111" => --SUB
				result(7 downto 0) <= oper1 - oper2;
			when "001000" => --AND
				result(7 downto 0) <= oper1 and oper2;
			when "001001" => --ANDI
				result(7 downto 0) <= oper1 and oper2;
			when "001010" => --OR
				result(7 downto 0) <= oper1 or oper2;
			when "001011" => --ORI
				result(7 downto 0) <= oper1 or oper2;
			when "001100" => --NEG
				result(7 downto 0) <= 0 - oper1;
			when "001101" => --INC
				result(7 downto 0) <= oper1 + 1;
			when "001110" => --DEC
				result(7 downto 0) <= oper1 - 1;
			when "001111" => --MOV
				result(7 downto 0) <= oper1;
			when "010000" => --BRBS	
				result(7 downto 0) <= oper1 + oper2;
			when "010001" => --BRBC	
				result(7 downto 0) <= oper1 + oper2;
			when "010010" => --SBC
				result(7 downto 0) <= oper1 - oper2 - carry;
			when "010011" => --SBCI
				result(7 downto 0) <= oper1 - oper2 - carry;
			when "010100" => --SBIW
				result<= oper1 & oper1m - oper2;
			when "011001" => --BLD				
				result(7 downto 0) <= oper1;
				result(to_integer(unsigned(sreg_sel))) <= sreg(6);
			when "011101" => --SWAP				
				result(7 downto 0) <= oper1(3 downto 0) & oper1(7 downto 4);
			when "100000" => --JMP
				result(7 downto 0) <= oper2;
			when "100001" => --RJMP
				result(7 downto 0) <= oper1 + oper2;					
			when "100010" => --IJMP
				result(7 downto 0) <= oper1;
			when "100011" => --LDI
				result(7 downto 0)<= oper2;
			when "100111" => --POP
				result <= SP + 1;
			when "101000" => --PUSH
				result <= SP - 1;				
			when "010111" => --LSR 
				result(7 downto 0)<='0' & oper1(7 downto 1);
			when others =>				
		end case;
	end process;
	
	oper1m <= Rrd;
	
	oper1 <= PC when (sel_oper1 = '0' and sel_oper1_PC = '1') else
				K when (sel_oper1 = '1' and sel_oper1_PC = '0') else
				Rdd;
	
	oper2 <= Rrd when (sel_oper2 = '0') else K;
	oper2ext <= (others => Rrd(7)) when (sel_oper2 = '0') else (others => K(7));

	dmemaddr <= SP when (sel_stack = "01") else
					SP + 1 when (sel_stack = "10") else
					result;

	rfdatain <= "00000000" & dmemout when (sel_rfdatain = '1' and sel_lpm = '0' ) else 
					"00000000" & imemdata when (sel_rfdatain = '1' and sel_lpm = '1') else 
					result;
					
--Status bits former
process (op, sreg, result, oper1) is
	begin
--		sbits <= (others => '0');
		sbits <= sreg;
		case(op) is
			when "000001" => -- ADD
				sbits(5) <= (oper1(3) and oper2(3)) or (oper2(3) and (not result(3))) or ((not result(3)) and oper1(3)); --Half carry
				sbits(4) <= result(7) xor ((oper1(7) and oper2(7) and (not result(7))) or ((not oper1(7)) and (not oper2(7)) and result(7))); -- Sign bit
				sbits(3) <= (oper1(7) and oper2(7) and (not result(7))) or ((not oper1(7)) and (not oper2(7)) and result(7)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
				sbits(0) <= (oper1(7) and oper2(7)) or (oper2(7) and (not result(7))) or ((not result(7)) and oper1(7)); --Carry
			when "000010" => --ADC
				sbits(5) <= (oper1(3) and oper2(3)) or (oper2(3) and (not result(3))) or ((not result(3)) and oper1(3)); --Half carry
				sbits(4) <= result(7) xor ((oper1(7) and oper2(7) and (not result(7))) or ((not oper1(7)) and (not oper2(7)) and result(7))); -- Sign
				sbits(3) <= (oper1(7) and oper2(7) and (not result(7))) or ((not oper1(7)) and (not oper2(7)) and result(7)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
				sbits(0) <= (oper1(7) and oper2(7)) or (oper2(7) and (not result(7))) or ((not result(7)) and oper1(7)); --Carry
			when "000011" => --SUBI
				sbits(5) <= ((not oper1(3)) and oper2(3)) or (oper2(3) and result(3)) or (result(3) and (not oper1(3))); --Half carry
				sbits(4) <= result(7) xor ((oper1(7) and (not oper2(7)) and (not result(7))) or ((not oper1(7)) and oper2(7) and result(7))); -- Sign
				sbits(3) <= (oper1(7) and (not oper2(7)) and (not result(7))) or ((not oper1(7)) and oper2(7) and result(7)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			   sbits(0) <= ((not oper1(7)) and oper2(7)) or (oper2(7) and result(7)) or (result(7) and (not oper1(7))); --Carry
			when "000100" => --EOR
				sbits(4) <= result(7) xor '0'; -- Sign
				sbits(3) <= '0'; -- Overflow
				sbits(2) <= result(7); --Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			when "000101" => --ASR
				sbits(4) <= result(7) xor (result(7) xor oper1(0)); -- Sign
				sbits(3) <= result(7) xor oper1(0); -- Overflow
				sbits(2) <= result(7); --Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
				sbits(0) <= oper1(0); --Carry
			when "000110" => --ADIW
				sbits(4) <= result(15) xor ((not oper1(7)) and result(15)); -- Sign
				sbits(3) <= (not oper1(7)) and result(15); -- Overflow
				sbits(2) <= result(15); --Negative
				sbits(1) <= (not result(15)) and (not result(14)) and (not result(13)) and (not result(12)) and (not result(11)) and (not result(10)) and (not result(9)) and (not result(8)) and
								(not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero	
				sbits(0) <= (not result(15)) and oper1(7);  --Carry
			when "000111" => --SUB
				sbits(5) <= ((not oper1(3)) and oper2(3)) or (oper2(3) and result(3)) or (result(3) and (not oper1(3))); --Half carry
				sbits(4) <= result(7) xor ((oper1(7) and (not oper2(7)) and (not result(7))) or ((not oper1(7)) and oper2(7) and result(7))); -- Sign
				sbits(3) <= (oper1(7) and (not oper2(7)) and (not result(7))) or ((not oper1(7)) and oper2(7) and result(7)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			   sbits(0) <= ((not oper1(7)) and oper2(7)) or (oper2(7) and result(7)) or (result(7) and (not oper1(7))); --Carry	
         when "001000" => --AND
				sbits(4) <= result(7) xor '0'; -- Sign
				sbits(3) <= '0'; -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			when "001001" => --ANDI
				sbits(4) <= result(7) xor '0'; -- Sign
				sbits(3) <= '0'; -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			when "001010" => --OR
				sbits(4) <= result(7) xor '0'; -- Sign
				sbits(3) <= '0'; -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			when "001011" => --ORI
				sbits(4) <= result(7) xor '0'; -- Sign
				sbits(3) <= '0'; -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			when "001100" => --NEG
				sbits(5) <= result(3) or oper1(3); --Half carry
				sbits(4) <= result(7) xor (result(7) and  (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0))); -- Sign
				sbits(3) <= result(7) and  (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			   sbits(0) <= result(7) or result(6) or result(5) or result(4) or result(3) or result(2) or result(1) or result(0); --Carry	
			when "001101" => --INC
				sbits(4) <= result(7) xor (result(7) and  (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0))); -- Sign
				sbits(3) <= result(7) and  (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			when "001110" => --DEC
				sbits(4) <= result(7) xor (result(7) and  (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0))); -- Sign
				sbits(3) <= result(7) and  (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			when "010010" => --SBC
				sbits(5) <= ((not oper1(3)) and oper2(3)) or (oper2(3) and result(3)) or (result(3) and (not oper1(3))); --Half carry
				sbits(4) <= result(7) xor ((oper1(7) and (not oper2(7)) and (not result(7))) or ((not oper1(7)) and oper2(7) and result(7))); -- Sign
				sbits(3) <= (oper1(7) and (not oper2(7)) and (not result(7))) or ((not oper1(7)) and oper2(7) and result(7)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)) and sreg(1); --Zero
				sbits(0) <= ((not oper1(7)) and oper2(7)) or (oper2(7) and result(7)) or (result(7) and (not oper1(7))); --Carry
			when "010011" => --SBCI
				sbits(5) <= ((not oper1(3)) and oper2(3)) or (oper2(3) and result(3)) or (result(3) and (not oper1(3))); --Half carry
				sbits(4) <= result(7) xor ((oper1(7) and (not oper2(7)) and (not result(7))) or ((not oper1(7)) and oper2(7) and result(7))); -- Sign
				sbits(3) <= (oper1(7) and (not oper2(7)) and (not result(7))) or ((not oper1(7)) and oper2(7) and result(7)); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)) and sreg(1); --Zero
				sbits(0) <= ((not oper1(7)) and oper2(7)) or (oper2(7) and result(7)) or (result(7) and (not oper1(7))); --Carry
			when "010100" => --SBIW
				sbits(4) <= result(15) xor ((not result(15)) and oper1(7)); -- Sign
				sbits(3) <= (not result(15)) and oper1(7); -- Overflow
				sbits(2) <= result(15); --Negative
				sbits(1) <= (not result(15)) and (not result(14)) and (not result(13)) and (not result(12)) and (not result(11)) and (not result(10)) and (not result(9)) and (not result(8)) and
								(not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero	
				sbits(0) <= result(15) and (not oper1(7));  --Carry
			when "010101" => --BCLR
				sbits(to_integer(unsigned(sreg_sel))) <= '0';
			when "010110" => --BSET
				sbits(to_integer(unsigned(sreg_sel))) <= '1';
			when "011000" => --BST
				sbits(6) <= oper1(to_integer(unsigned(sreg_sel)));
			when "110000" => --LSL
				sbits(5) <= oper1(3); --Half carry
				sbits(4) <= result(7) xor (result(7) xor oper1(7)); -- Sign
				sbits(3) <= result(7) xor oper1(7); -- Overflow
				sbits(2) <= result(7); -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			   sbits(0) <= oper1(7); --Carry		
			when "010111" => --LSR
				sbits(4) <= '0' xor ('0' xor oper1(0)); -- Sign
				sbits(3) <= '0' xor oper1(0); -- Overflow
				sbits(2) <= '0'; -- Negative
				sbits(1) <= (not result(7)) and (not result(6)) and (not result(5)) and (not result(4)) and (not result(3)) and (not result(2)) and (not result(1)) and (not result(0)); --Zero
			   sbits(0) <= oper1(0); --Carry		
			when others =>
		end case;
	end process;
	
--Data memory
	process (clk, memre, memwe, rst, dmemaddr)
   begin		
		addr <= dmemaddr(4 downto 0);	
			if (rst = '1') then
				dmem <= (OTHERS => (OTHERS => '0'));
				dmem(1) <= "00001110";
				dmem(3) <= "00000110";
				dmem(4) <= "00000101";
				dmem(5) <= "00000110";
				dmem(6) <= "00000111";
				ready <= '0';
			elsif (memwe = '0') then
				dmemout <= dmem(to_integer(unsigned(addr)));
			elsif (rising_edge(clk)) then
				dmem(to_integer(unsigned(addr))) <= dmemin;
				ready <= '1';
			end if;
   end process;  	

dmemin <= RMd;
res_out <= rfdatain(7 downto 0);

end Behavioral;
