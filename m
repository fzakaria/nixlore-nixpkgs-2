From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: edk2 (cross-compilation from x86_64 to aarch64)
Date: Mon, 24 Jul 2023 16:08:40 +0000
Message-ID: <245188.c1648206265@nixpkgs.nixlore.dev>
In-Reply-To: <245188@nixpkgs.nixlore.dev>
References: <245188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245188#issuecomment-1648206265
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I had binfmt for aarch64-linux emulated, I disabled it and now build fails even earlier when it tries to run antlr built for aarch64-linux:

```
unpacking sources
unpacking source archive /nix/store/dds359yh0xxxwzn6f13j8ivzj3qackr9-source
source root is source
patching sources
applying patch /nix/store/ibzhl9qgac5n2gkd36zc28wgq33alj54-0021-Tweak-the-tools_def-to-support-cross-compiling.patch
patching file BaseTools/Conf/tools_def.template
Hunk #1 succeeded at 1319 (offset -980 lines).
Hunk #2 succeeded at 1351 (offset -980 lines).
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./CryptoPkg/Library/OpensslLib/openssl/krb5/src/config/con>
Updating Autotools / GNU config script to a newer upstream version: ./MdeModulePkg/Universal/RegularExpressionDxe/oniguruma/co>
Updating Autotools / GNU config script to a newer upstream version: ./CryptoPkg/Library/OpensslLib/openssl/krb5/src/config/con>
Updating Autotools / GNU config script to a newer upstream version: ./MdeModulePkg/Universal/RegularExpressionDxe/oniguruma/co>
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./CryptoPkg/Library/OpensslLib/openssl/krb5/src/config/con>
Updating Autotools / GNU config script to a newer upstream version: ./MdeModulePkg/Universal/RegularExpressionDxe/oniguruma/co>
Updating Autotools / GNU config script to a newer upstream version: ./CryptoPkg/Library/OpensslLib/openssl/krb5/src/config/con>
Updating Autotools / GNU config script to a newer upstream version: ./MdeModulePkg/Universal/RegularExpressionDxe/oniguruma/co>
configuring
no configure script, doing nothing
building
build flags: -j20 SHELL=/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/bash -C BaseTools
make: Entering directory '/build/source/BaseTools'
make -C Source/C
make -C Source/Python
make[1]: Entering directory '/build/source/BaseTools/Source/C'
make[1]: Entering directory '/build/source/BaseTools/Source/Python'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/build/source/BaseTools/Source/Python'
Attempting to detect HOST_ARCH from 'uname -m': x86_64
Detected HOST_ARCH of X64 using uname.
mkdir -p .
mkdir ./libs
mkdir ./bin
make -C VfrCompile VfrLexer.h
make -C Common
make[2]: Entering directory '/build/source/BaseTools/Source/C/VfrCompile'
make[2]: Entering directory '/build/source/BaseTools/Source/C/Common'
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>
aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>aarch64-unknown-linux-gnu-gcc  -c  -I .. -I ../Include/Common -I ../Include/ -I ../Include/IndustryStandard -I ../Common/ -I .>BIN_DIR='.' make -C Pccts/dlg
BIN_DIR='.' make -C Pccts/antlr
make[3]: Entering directory '/build/source/BaseTools/Source/C/VfrCompile/Pccts/dlg'
make[3]: Entering directory '/build/source/BaseTools/Source/C/VfrCompile/Pccts/antlr'
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  antlr.c -o antlr.o
aarch64-unknown-linux-gnu-gcc -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536 -c dlg_p.c
aarch64-unknown-linux-gnu-gcc -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536 -c dlg_a.c
aarch64-unknown-linux-gnu-gcc -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536 -c main.c
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536  err.c -o err.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  scan.c -o scan.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536 ../support/set/set.c
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  err.c -o err.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  bits.c -o bits.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536  support.c -o support.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536  output.c -o output.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536  relabel.c -o relabel.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536  automata.c -o automata.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  build.c -o build.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  fset2.c -o fset2.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  fset.c -o fset.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  gen.c -o gen.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  globals.c -o globals.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  hash.c -o hash.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  lex.c -o lex.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  main.c -o main.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  misc.c -o misc.o
aarch64-unknown-linux-gnu-gcc -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536 -c -o set.o ../support/set/set>
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  pred.c -o pred.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  egman.c -o egman.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  mrhoist.c -o mrhoist.o
aarch64-unknown-linux-gnu-gcc -c -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536  fcache.c -o fcache.o
aarch64-unknown-linux-gnu-gcc -O -I. -I../support/set -I../h -DUSER_ZZSYN -DZZLEXBUFSIZE=65536 -o ./dlg dlg_p.o dlg_a.o main.o>
make[3]: Leaving directory '/build/source/BaseTools/Source/C/VfrCompile/Pccts/dlg'
aarch64-unknown-linux-gnu-ar crs ../libs/libCommon.a BasePeCoff.o BinderFuncs.o CommonLib.o Crc32.o Decompress.o EfiCompress.o>
make[2]: Leaving directory '/build/source/BaseTools/Source/C/Common'
aarch64-unknown-linux-gnu-gcc -O -I. -I../support/set -I../h -DUSER_ZZSYN  -DZZLEXBUFSIZE=65536 -o ./antlr antlr.o scan.o err.>
make[3]: Leaving directory '/build/source/BaseTools/Source/C/VfrCompile/Pccts/antlr'
Pccts/antlr/antlr -CC -e3 -ck 3 -k 2 -fl VfrParser.dlg -ft VfrTokens.h -o . VfrSyntax.g
/nix/store/p6dlr3skfhxpyphipg2bqnj52999banh-bash-5.2-p15/bin/bash: line 1: Pccts/antlr/antlr: cannot execute: required file no>
make[2]: *** [GNUmakefile:52: VfrParser.dlg] Error 127
make[2]: Leaving directory '/build/source/BaseTools/Source/C/VfrCompile'
make[1]: *** [GNUmakefile:86: VfrCompile/VfrLexer.h] Error 2
make[1]: Leaving directory '/build/source/BaseTools/Source/C'
make: *** [GNUmakefile:19: Source/C] Error 2
make: Leaving directory '/build/source/BaseTools'
note: keeping build directory '/tmp/nix-build-edk2-aarch64-unknown-linux-gnu-202305.drv-0'
```
