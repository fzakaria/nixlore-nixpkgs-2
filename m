From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch: fix build on Darwin
Date: Sun, 01 Nov 2020 12:33:21 +0000
Message-ID: <102230.c720081438@nixpkgs.nixlore.dev>
In-Reply-To: <102230@nixpkgs.nixlore.dev>
References: <102230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102230#issuecomment-720081438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102230` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libretro.dolphin

  12 packages failed to build:

- libretro.atari800
- libretro.beetle-psx-hw
- libretro.citra
- libretro.fbalpha2012
- libretro.fbneo
- libretro.mame
- libretro.mame2016
- libretro.mupen64plus
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.vecx

  60 packages built:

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
- libretro.virtualjaguar
- libretro.yabause
- retroarch
- retroarchBare

atari800
```
ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
Undefined symbols for architecture x86_64:
  "_fmemopen", referenced from:
      _StateSav_ReadAtariStateMem in statesav.o
  "_open_memstream", referenced from:
      _StateSav_SaveAtariStateMem in statesav.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:547: atari800_libretro.dylib] Error 1
```
beetle-psx-hw
```
CXX parallel-psx/vulkan/vulkan.cpp
CXX parallel-psx/vulkan/shader.cpp
CXX parallel-psx/vulkan/wsi.cpp
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
parallel-psx/vulkan/wsi_timing.cpp:241:35: error: use of undeclared identifier 'TIMER_ABSTIME'
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, nullptr);
                                         ^
1 error generated.
make: *** [Makefile:654: parallel-psx/vulkan/wsi_timing.o] Error 1
make: *** Waiting for unfinished jobs....
CXX parallel-psx/SPIRV-Cross/spirv_cfg.cpp
CXX parallel-psx/SPIRV-Cross/spirv_cross.cpp
1 warning generated.
CXX mednafen/psx/gpu.cpp
```
citra
```
[ 42%] Building CXX object externals/dynarmic/src/CMakeFiles/dynarmic.dir/backend/x64/emit_x64_vector_floating_point.cpp.o
[ 42%] Building CXX object externals/dynarmic/src/CMakeFiles/dynarmic.dir/backend/x64/hostloc.cpp.o
[ 42%] Building CXX object externals/dynarmic/src/CMakeFiles/dynarmic.dir/backend/x64/perf_map.cpp.o
[ 42%] Building CXX object externals/dynarmic/src/CMakeFiles/dynarmic.dir/backend/x64/reg_alloc.cpp.o
[ 43%] Building CXX object externals/dynarmic/src/CMakeFiles/dynarmic.dir/backend/x64/exception_handler_generic.cpp.o
[ 43%] Linking CXX static library libdynarmic.a
[ 43%] Built target dynarmic
make: *** [Makefile:114: all] Error 2
```
fbneo
```
/drv/toaplan -I../../burn/drv/taito -I../../burn/drv/irem -I../../dep/generated -I../../dep/libs
clang-7: error: unsupported argument '4' to option 'flto='
clang-7: warning: -Wl,--gc-sections: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: optimization flag '-frounding-math' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fwhole-program' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fuse-linker-plugin' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-jumps=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-loops=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-ffloat-store' is not supported [-Wignored-optimization-argument]
make: *** [Makefile:672: ../../burner/libretro/libretro-common/file/file_path.o] Error 1
make: *** Waiting for unfinished jobs....
clang-7: error: unsupported argument '4' to option 'flto='
clang-7: warning: -Wl,--gc-sections: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: optimization flag '-frounding-math' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fwhole-program' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fuse-linker-plugin' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-jumps=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-loops=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-ffloat-store' is not supported [-Wignored-optimization-argument]
clang-7: error: unsupported argument '4' to option 'flto='
clang-7: warning: -Wl,--gc-sections: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: optimization flag '-frounding-math' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fwhole-program' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fuse-linker-plugin' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-jumps=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-loops=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-ffloat-store' is not supported [-Wignored-optimization-argument]
make: *** [Makefile:672: ../../burner/libretro/libretro-common/compat/compat_posix_string.o] Error 1
make: *** [Makefile:672: ../../burner/libretro/libretro-common/encodings/encoding_utf.o] Error 1
clang-7: error: unsupported argument '4' to option 'flto='
clang-7: warning: -Wl,--gc-sections: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: optimization flag '-frounding-math' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fwhole-program' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fuse-linker-plugin' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-jumps=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-loops=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-ffloat-store' is not supported [-Wignored-optimization-argument]
make: *** [Makefile:672: ../../burner/libretro/libretro-common/compat/compat_strcasestr.o] Error 1
```
mame
```
/obj/x64/libretro/src/mame/video/nitedrvr.o ../../../../libretro/obj/x64/libretro/src/mame/video/offtwall.o ../../../../libretro/obj/x64/libretro/src/mame/video/orbit.o ../../../../libretro/obj/x64/libretro/src/mame/video/poolshrk.o ../../../../libretro/obj/x64/libretro/src/mame/video/rampart.o ../../../../libretro/obj/x64/libretro/src/mame/video/relief.o ../../../../libretro/obj/x64/libretro/src/mame/video/runaway.o ../../../../libretro/obj/x64/libretro/src/mame/video/shuuz.o ../../../../libretro/obj/x64/libretro/src/mame/video/skullxbo.o ../../../../libretro/obj/x64/libretro/src/mame/video/skydiver.o ../../../../libretro/obj/x64/libretro/src/mame/video/skyraid.o ../../../../libretro/obj/x64/libretro/src/mame/video/sprint2.o ../../../../libretro/obj/x64/libretro/src/mame/video/sprint4.o ../../../../libretro/obj/x64/libretro/src/mame/video/sprint8.o ../../../../libretro/obj/x64/libretro/src/mame/video/starshp1.o ../../../../libretro/obj/x64/libretro/src/mame/video/subs.o ../../../../libretro/obj/x64/libretro/src/mame/video/tank8.o ../../../../libretro/obj/x64/libretro/src/mame/video/thunderj.o ../../../../libretro/obj/x64/libretro/src/mame/video/tia.o ../../../../libretro/obj/x64/libretro/src/mame/video/toobin.o ../../../../libretro/obj/x64/libretro/src/mame/video/triplhnt.o ../../../../libretro/obj/x64/libretro/src/mame/video/tunhunt.o ../../../../libretro/obj/x64/libretro/src/mame/video/ultratnk.o ../../../../libretro/obj/x64/libretro/src/mame/video/videopin.o ../../../../libretro/obj/x64/libretro/src/mame/video/vindictr.o ../../../../libretro/obj/x64/libretro/src/mame/video/wolfpack.o ../../../../libretro/obj/x64/libretro/src/mame/video/xybots.o  2>&1 > /dev/null | sed -e '/.o) has no symbols$/d'
make[2]: Leaving directory '/private/tmp/nix-build-libretro-mame-2020-03-06.drv-0/mame-ed987ad/build/projects/retro/mame/gmake-osx-clang'
make[1]: *** [makefile:1432: macosx_x64_clang] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-libretro-mame-2020-03-06.drv-0/mame-ed987ad'
make: *** [Makefile.libretro:175: build] Error 2
```
mame2016
```
python scripts/build/complay.py src/mame/layout/18w.lay build/generated/mame/layout/18w.lh layout_18w
Compressing src/mame/layout/24cdjuke.lay...
python scripts/build/complay.py src/mame/layout/24cdjuke.lay build/generated/mame/layout/24cdjuke.lh layout_24cdjuke
ld: warning: passed two min versions (10.4.0, 10.12) for platform macOS. Using 10.12.
ld: framework not found CoreServices
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [genie.make:369: ../../bin/darwin/genie] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libretro-mame2016-2020-03-06.drv-0/mame2016-libretro-02987af/3rdparty/genie/build/gmake.darwin'
make[1]: *** [makefile:1447: 3rdparty/genie/bin/darwin/genie] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/private/tmp/nix-build-libretro-mame2016-2020-03-06.drv-0/mame2016-libretro-02987af'
make: *** [Makefile.libretro:197: build] Error 2
```
mupen64plus
```
ACROS -D__LIBRETRO__ -DUSE_FILE32API -DM64P_PLUGIN_API -DM64P_CORE_PROTOTYPES -D_ENDUSER_RELEASE -DSINC_LOWER_QUALITY -DTXFILTER_LIB -D__VEC4_OPT -DMUPENPLUSAPI -I./custom -I./custom/mupen64plus-core -I./custom/android/include -I./custom/GLideN64 -I./GLideN64/src -I./GLideN64/src/osal -I./mupen64plus-core/src -I./mupen64plus-core/src/api -I./custom/mupen64plus-core/plugin/audio_libretro -I./libretro-common/include -I./libretro -I./GLideN64/src/inc -I./xxHash -I./custom/dependencies/libpng -I./custom/dependencies/libzlib -D__MACOSX__ -DOSX -DOS_MAC_OS_X -fPIC  -DCORE -DHAVE_OPENGL -DNEW_DYNAREC=2 -DDYNAREC -I./mupen64plus-core/src/asm_defines/ -c GLideN64/src/PostProcessor.cpp -o GLideN64/src/PostProcessor.o
In file included from GLideN64/src/PaletteTexture.cpp:7:
./GLideN64/src/PaletteTexture.h:7:10: fatal error: 'malloc.h' file not found
#include <malloc.h>
         ^~~~~~~~~~
1 error generated.
make: *** [Makefile:537: GLideN64/src/PaletteTexture.o] Error 1
make: *** Waiting for unfinished jobs....
```
picodrive
```
please install libsdl (libsdl1.2-dev)
```
play
```
In file included from /tmp/nix-build-libretro-play-2020-03-06.drv-0/play--884ae3b/deps/Framework/src/PathUtils.cpp:54:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:13:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:15:
In file included from /nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/dispatch/dispatch.h:48:
/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/os/object.h:75:9: fatal error: 'objc/NSObject.h' file not found
#import <objc/NSObject.h>
        ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/build.make:576: Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/__/__/src/PathUtils.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /tmp/nix-build-libretro-play-2020-03-06.drv-0/play--884ae3b/deps/Framework/src/string_cast_sjis.cpp:6:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:13:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:15:
In file included from /nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/dispatch/dispatch.h:48:
/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/os/object.h:75:9: fatal error: 'objc/NSObject.h' file not found
#import <objc/NSObject.h>
        ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/build.make:654: Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/__/__/src/string_cast_sjis.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:405: Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/all] Error 2
make: *** [Makefile:114: all] Error 2
```
ppsspp
```
/tmp/nix-build-libretro-ppsspp-2020-03-06.drv-0/ppsspp-bf1777f/ext/discord-rpc/src/discord_register_osx.m:4:9: fatal error: 'AppKit/AppKit.h' file not found                                #import <AppKit/AppKit.h>                                                                                                                                                                           ^~~~~~~~~~~~~~~~~                                                                                                                                                                   1 error generated.                                                                                                                                                                          make[2]: *** [ext/discord-rpc-build/CMakeFiles/discord-rpc.dir/build.make:121: ext/discord-rpc-build/CMakeFiles/discord-rpc.dir/__/discord-rpc/src/discord_register_osx.m.o] Error 1        make[1]: *** [CMakeFiles/Makefile2:1249: ext/discord-rpc-build/CMakeFiles/discord-rpc.dir/all] Error 2                                                                                      make[1]: *** Waiting for unfinished jobs....
```
vecx
```
ld: warning: ignoring file /nix/store/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/resource-root/lib/darwin/libclang_rt.10.4.a, missing required architecture i386 in file[10/45215]e/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/resource-root/lib/darwin/libclang_rt.10.4.a (1 slices)                                                                               Undefined symbols for architecture i386:                                                                                                                                                      "___memcpy_chk", referenced from:                                                                                                                                                               _retro_load_game in libretro.o                                                                                                                                                          "___stack_chk_fail", referenced from:                                                                                                                                                           _e6809_sstep in e6809.o                                                                                                                                                                     _retro_set_environment in libretro.o                                                                                                                                                        _retro_init in libretro.o                                                                                                                                                                   _check_variables in libretro.o                                                                                                                                                              _retro_load_game in libretro.o                                                                                                                                                              _retro_run in libretro.o
  "___stack_chk_guard", referenced from:
      _e6809_sstep in e6809.o
      _retro_set_environment in libretro.o
      _retro_init in libretro.o
      _check_variables in libretro.o
      _retro_load_game in libretro.o
      _retro_run in libretro.o
      _e6809_sstep in e6809.o
      _retro_set_environment in libretro.o
      _retro_init in libretro.o
      _check_variables in libretro.o
      _retro_load_game in libretro.o
      _retro_run in libretro.o
  "___strcat_chk", referenced from:
      _retro_set_environment in libretro.o
  "_calloc", referenced from:
      _retro_set_environment in libretro.o
  "_free", referenced from:
      _retro_set_environment in libretro.o
  "_memcpy", referenced from:
      _e8910_serialize in e8910.o
      _e8910_deserialize in e8910.o
      _retro_load_game in libretro.o
      _vecx_serialize in vecx.o
      _vecx_deserialize in vecx.o
  "_memset", referenced from:
      _e8910_callback in e8910.o
      _retro_load_game in libretro.o
      _retro_unload_game in libretro.o
      _osint_render in libretro.o
      _retro_run in libretro.o
  "_strcmp", referenced from:
      _retro_set_environment in libretro.o
      _check_variables in libretro.o
  "_strcpy", referenced from:
      _retro_set_environment in libretro.o
  "_strlen", referenced from:
      _retro_set_environment in libretro.o
ld: symbol(s) not found for architecture i386
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile.libretro:617: vecx_libretro.dylib] Error 1
```
