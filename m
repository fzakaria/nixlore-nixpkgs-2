From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: fix build on darwin
Date: Fri, 16 Oct 2020 19:11:36 +0000
Message-ID: <100748.c710451058@nixpkgs.nixlore.dev>
In-Reply-To: <100748@nixpkgs.nixlore.dev>
References: <100748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100748#issuecomment-710451058
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current build log.

Build log
```
$ nix-build -A tinycc                           
these derivations will be built:
  /nix/store/2s62izvk9958m823dwl3b9fhs17g5qcp-tcc-0.9.27.drv
building '/nix/store/2s62izvk9958m823dwl3b9fhs17g5qcp-tcc-0.9.27.drv'...
unpacking sources
unpacking source archive /nix/store/88zp96ahazyb5l9gg0gmv0g934021rg1-source
source root is source
patching sources
configuring
configure flags: --disable-static --prefix=/nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27 --sysincludepaths=/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include --libpaths=/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib --crtprefix=/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib
Binary directory    /nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27/bin
TinyCC directory    /nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27/lib/tcc
Library directory   /nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27/lib
Include directory   /nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27/include
Manual directory    /nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27/share/man
Info directory      /nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27/share/info
Doc directory       /nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27/share/doc
/usr/include dir    /nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include
Source path         /private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-tcc-0.9.27.drv-0/source
C compiler          gcc (9.3)
Target OS           Darwin
CPU                 x86_64
Config              OSX static=no
Creating config.mak and config.h
building
build flags: -j4 -l4 SHELL=/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash
gcc -o tcc.o -c tcc.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o tccgen.o -c tccgen.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o tccelf.o -c tccelf.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o tccasm.o -c tccasm.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o tccrun.o -c tccrun.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o x86_64-gen.o -c x86_64-gen.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o x86_64-link.o -c x86_64-link.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o i386-asm.o -c i386-asm.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o tccmacho.o -c tccmacho.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
In file included from /nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/string.h:192,
                 from tcc.h:31,
                 from tccmacho.c:18:
tccmacho.c: In function 'add_segment':
tccmacho.c:265:5: warning: '__builtin_strncpy' specified bound 16 equals destination size [-Wstringop-truncation]
  265 |     strncpy(sc->segname, name, 16);
      |     ^~~~~~~
In function 'add_section',
    inlined from 'collect_sections' at tccmacho.c:649:22,
    inlined from 'macho_output_file' at tccmacho.c:814:9:
tccmacho.c:285:5: warning: '__builtin_strncpy' specified bound 16 equals destination size [-Wstringop-truncation]
  285 |     strncpy(sec->sectname, name, 16);
      |     ^~~~~~~
perl ./texi2pod.pl tcc-doc.texi tcc-doc.pod
makeinfo --no-split --html --number-sections -o tcc-doc.html tcc-doc.texi
makeinfo tcc-doc.texi || true
pod2man --section=1 --center="Tiny C Compiler" --release="0.9.27" tcc-doc.pod >tcc.1 && rm -f tcc-doc.pod
gcc -o tccpp.o -c tccpp.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -o libtcc.o -c libtcc.c -DCONFIG_USR_INCLUDE="\"/nix/store/0h2h20ksfx8vrbbd4ccyncr4q56lywhq-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/usr/lib\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-format-truncation -I. 
gcc -dynamiclib -current_version 0.9.27 -compatibility_version 0.9.27 -install_name @rpath/libtcc.dylib -o libtcc.dylib libtcc.o tccpp.o tccgen.o tccelf.o tccasm.o tccrun.o x86_64-gen.o x86_64-link.o i386-asm.o tccmacho.o -flat_namespace -undefined warning 
ld: warning: passed two min versions (10.6.0, 10.12) for platform macOS. Using 10.12.
gcc -o tcc tcc.o libtcc.dylib -lm -lpthread -ldl -flat_namespace -undefined warning -Wl,-rpath,"@executable_path/." -Wl,-rpath,"/nix/store/9f5d3bfqfa551sapw19sn5dq0049n25j-tcc-0.9.27/lib"
ld: warning: passed two min versions (10.6.0, 10.12) for platform macOS. Using 10.12.
make[1]: Entering directory '/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-tcc-0.9.27.drv-0/source/lib'
../tcc -c libtcc1.c -o libtcc1.o -B.. -I..
../tcc -c va_list.c -o va_list.o -B.. -I..
../tcc -c bt-exe.c -o ../bt-exe.o -B.. -I..
In file included from bt-exe.c:6:
In file included from ../tccrun.c:21:
In file included from ../tcc.h:28:
../tcc.h:28: error: include file 'stdarg.h' not found
make[1]: *** [Makefile:83: ../bt-exe.o] Error 1
make[1]: Leaving directory '/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-tcc-0.9.27.drv-0/source/lib'
make: *** [Makefile:269: libtcc1.a] Error 2
builder for '/nix/store/2s62izvk9958m823dwl3b9fhs17g5qcp-tcc-0.9.27.drv' failed with exit code 2
error: build of '/nix/store/2s62izvk9958m823dwl3b9fhs17g5qcp-tcc-0.9.27.drv' failed
```
