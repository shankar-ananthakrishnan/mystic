@echo off

if x%1==x goto invalid_syntax
if not exist %1.scr goto file_not_found

if exist mc_core.com erase mc_core.com

if x%ASSEMBLER%==x goto invalid_syntax
%ASSEMBLER% %1.scr;

if x%LINKER%==x goto invalid_syntax
%LINKER% mc_core %2 %3 %4 %5 %6 %7 %8 %9 %1.obj mc_init;
if exist mc_core.com goto rename_module

if exist mc_core.com goto rename_module

if x%EXE2COM%==x goto invalid_syntax
%EXE2COM% mc_core.exe mc_core.com

:rename_module
if exist %1.com erase %1.com
rename mc_core.com %1.com
erase %1.obj
goto done

:file_not_found
echo MC_Build was unable to locate screen saver module [%1].
goto done

:invalid_syntax
echo ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
echo ³ MC_Build (generic) builds a Mystic-based screen saver for DOS.              ³
echo ³                                                                             ³
echo ³ Syntax : MC_Build BaseName [Module1 ... Module8]                            ³
echo ³          BaseName - name of screen saver module (extension .Scr).           ³
echo ³          ModuleN  - optional OBJs/LIBs to be linked.                        ³
echo ³                                                                             ³
echo ³ Please set environment variables as follows before using MC_Build:          ³
echo ³                                                                             ³
echo ³          ASSEMBLER=(your assembler with command line options)               ³
echo ³          LINKER   =(your linker with command line options)                  ³
echo ³          EXE2COM  =(your Exe-to-Com converter with options)                 ³
echo ³                                                                             ³
echo ³ Your assembler, linker and EXE-to-COM converter must be able to accept      ³
echo ³ command line arguments as do TAsm, TLink, Masm, Link and Exe2Bin.           ³
echo ³                                                                             ³
echo ³ Example: Set ASSEMBLER=OPTasm                                               ³
echo ³          Set LINKER=BLink                                                   ³
echo ³          Set EXE2COM=Exe2Bin                                                ³
echo ³          MC_Build Havoc! Get.Obj Rand.Obj Put.Obj                           ³
echo ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

:done
echo+
