From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: fix build on darwin
Date: Sat, 28 Nov 2020 02:58:48 +0000
Message-ID: <100748.c735031959@nixpkgs.nixlore.dev>
In-Reply-To: <100748@nixpkgs.nixlore.dev>
References: <100748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100748#issuecomment-735031959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on Darwin:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/88zp96ahazyb5l9gg0gmv0g934021rg1-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --disable-static --prefix=/nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27 --cc=cc --elfinterp=/usr/lib/dyld --crtprefix=/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib --sysincludepaths=/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:\{B\}/include --libpaths=/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib
Binary directory    /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/bin
TinyCC directory    /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib/tcc
Library directory   /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib
Include directory   /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/include
Manual directory    /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/share/man
Info directory      /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/share/info
Doc directory       /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/share/doc
/usr/include dir    /nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include
Source path         /private/tmp/nix-build-tcc-0.9.27.drv-0/source
C compiler          cc (7.1)
Target OS           Darwin
CPU                 x86_64
Config              OSX static=no
Creating config.mak and config.h
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4 SHELL=/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash
cc -o tcc.o -c tcc.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o libtcc.o -c libtcc.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o tccpp.o -c tccpp.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o tccgen.o -c tccgen.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o tccelf.o -c tccelf.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o tccasm.o -c tccasm.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o tccrun.o -c tccrun.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o x86_64-gen.o -c x86_64-gen.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o x86_64-link.o -c x86_64-link.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o i386-asm.o -c i386-asm.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
cc -o tccmacho.o -c tccmacho.c -DCONFIG_USR_INCLUDE="\"/nix/store/afpv8r50svbrmdmk56wcwpzyp5zac3l5-SDKs/MacOSX10.12.sdk/usr/include\"" -DCONFIG_TCC_SYSINCLUDEPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include:{B}/include\"" -DCONFIG_TCC_LIBPATHS="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_CRTPREFIX="\"/nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib\"" -DCONFIG_TCC_ELFINTERP="\"/usr/lib/dyld\"" -DTCC_TARGET_X86_64 -DTCC_TARGET_MACHO       -DONE_SOURCE=0 -Wall -O2 -Wdeclaration-after-statement -fno-strict-aliasing -fheinous-gnu-extensions -Wno-pointer-sign -Wno-sign-compare -Wno-unused-result -Wno-string-plus-int -I. 
perl ./texi2pod.pl tcc-doc.texi tcc-doc.pod
makeinfo --no-split --html --number-sections -o tcc-doc.html tcc-doc.texi
makeinfo tcc-doc.texi || true
pod2man --section=1 --center="Tiny C Compiler" --release="0.9.27" tcc-doc.pod >tcc.1 && rm -f tcc-doc.pod
cc -dynamiclib -current_version 0.9.27 -compatibility_version 0.9.27 -install_name @rpath/libtcc.dylib -o libtcc.dylib libtcc.o tccpp.o tccgen.o tccelf.o tccasm.o tccrun.o x86_64-gen.o x86_64-link.o i386-asm.o tccmacho.o -flat_namespace -undefined warning 
cc -o tcc tcc.o libtcc.dylib -lm -lpthread -ldl -flat_namespace -undefined warning -Wl,-rpath,"@executable_path/." -Wl,-rpath,"/nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib"
make[1]: Entering directory '/private/tmp/nix-build-tcc-0.9.27.drv-0/source/lib'
../tcc -c libtcc1.c -o libtcc1.o -B.. -I..
../tcc -c alloca86_64.S -o alloca86_64.o -B.. -I..
../tcc -c alloca86_64-bt.S -o alloca86_64-bt.o -B.. -I..
../tcc -c va_list.c -o va_list.o -B.. -I..
../tcc -c bt-exe.c -o ../bt-exe.o -B.. -I..
../tcc -c bt-log.c -o ../bt-log.o -B.. -I..
../tcc -c bcheck.c -o ../bcheck.o -B.. -I.. -g
../tcc -ar rcs ../libtcc1.a libtcc1.o alloca86_64.o alloca86_64-bt.o va_list.o
make[1]: Leaving directory '/private/tmp/nix-build-tcc-0.9.27.drv-0/source/lib'
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
check flags: -j4 -l4 SHELL=/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash VERBOSE=y test
make[1]: Entering directory '/private/tmp/nix-build-tcc-0.9.27.drv-0/source/tests'
------------ hello-exe ------------
------------ hello-run ------------
tcc: error: library 'c' not found
tcc: error: library 'c' not found
tcc: error: undefined symbol '_printf'
+ ../tcc -vv
+ ../tcc -vv
tcc version 0.9.27 (x86_64 Darwin)
install: /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib/tcc
include:
  /nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include
  /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib/tcc/include
libraries:
  /nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib
libtcc1:
  /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib/tcc/libtcc1.a
crt:
  /nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib
elfinterp:
  /usr/lib/dyld
tcc version 0.9.27 (x86_64 Darwin)
install: /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib/tcc
include:
  /nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/include
  /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib/tcc/include
libraries:
  /nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib
libtcc1:
  /nix/store/v73wgpy49fh56y7qim9pf7i6alwhg7il-tcc-0.9.27/lib/tcc/libtcc1.a
crt:
  /nix/store/i09q4si3r6ad3iblrdjxfmvl8bks6amg-Libsystem-osx-10.12.6/lib
elfinterp:
  /usr/lib/dyld
+ otool -L ../tcc
+ otool -L ../tcc
../tcc:
../tcc:
	@rpath/libtcc.dylib (compatibility version 0.9.27, current version 0.9.27)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
	@rpath/libtcc.dylib (compatibility version 0.9.27, current version 0.9.27)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
+ exit 1
+ exit 1
make[2]: *** [Makefile:99: hello-exe] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile:103: hello-run] Error 1
make[1]: *** [Makefile:95: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-tcc-0.9.27.drv-0/source/tests'
make: *** [Makefile:393: test] Error 2
```
