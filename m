From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch: fix build on Darwin
Date: Mon, 02 Nov 2020 09:57:48 +0000
Message-ID: <102230.c720366700@nixpkgs.nixlore.dev>
In-Reply-To: <102230@nixpkgs.nixlore.dev>
References: <102230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102230#issuecomment-720366700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102230` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libretro.beetle-psx-hw
- libretro.citra
- libretro.fbalpha2012
- libretro.fbneo
- libretro.mupen64plus
- libretro.picodrive

  4 packages failed to build:

- libretro.dolphin
- libretro.mame
- libretro.play
- libretro.ppsspp

  63 packages built:

- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-snes
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.bluemsx
- libretro.bsnes-mercury
- libretro.desmume
- libretro.desmume2015
- libretro.dosbox
- libretro.eightyone
- libretro.fceumm
- libretro.fmsx
- libretro.freeintv
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.mesen
- libretro.meteor
- libretro.mgba
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx_rearmed
- libretro.prboom
- libretro.prosystem
- libretro.quicknes
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.tgbdual
- libretro.tic80
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.virtualjaguar
- libretro.yabause
- retroarch
- retroarchBare

dolphin
```
/tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/DolphinLibretro/Input.cpp:49:31: warning: no previous extern declaration for non-static variable 'rumble' [-Wmissing-variable-declarations]
struct retro_rumble_interface rumble;
                              ^
/tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/DolphinLibretro/Main.cpp:55:21: warning: no previous extern declaration for non-static variable 'environ_cb' [-Wmissing-variable-declarations]
retro_environment_t environ_cb;
                    ^
[100%] Building CXX object Source/Core/DolphinLibretro/CMakeFiles/dolphin_libretro.dir/Video.cpp.o
1 warning generated.
1 warning generated.
[100%] Linking CXX shared library ../../../dolphin_libretro.dylib
clang-7: error: unsupported option '-static-libgcc'
make[2]: *** [Source/Core/DolphinLibretro/CMakeFiles/dolphin_libretro.dir/build.make:248: dolphin_libretro.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:1912: Source/Core/DolphinLibretro/CMakeFiles/dolphin_libretro.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
```
mame: still the log above

play: Missing Foundation Framework
```
/tmp/nix-build-libretro-play-2020-03-06.drv-0/play--884ae3b/deps/Framework/src/PathUtils.cpp:55:10: fatal error: 'Foundation/Foundation.h' file not found
#include <Foundation/Foundation.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/build.make:576: Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/__/__/src/PathUtils.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:405: Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/all] Error 2
make: *** [Makefile:114: all] Error 2
```
ppsspp
```
Scanning dependencies of target ppsspp_libretro
[ 98%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/LibretroGraphicsContext.cpp.o
[ 99%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/libretro.cpp.o
[ 99%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/LibretroVulkanContext.cpp.o
[ 99%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/LibretroGLContext.cpp.o
[ 99%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/libretro_vulkan.cpp.o
[100%] Linking CXX shared library ../lib/ppsspp_libretro.dylib
ld: warning: passed two min versions (10.7.0, 10.12) for platform macOS. Using 10.12.
ld: unknown option: -Bsymbolic
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [libretro/CMakeFiles/ppsspp_libretro.dir/build.make:194: lib/ppsspp_libretro.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:1298: libretro/CMakeFiles/ppsspp_libretro.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
