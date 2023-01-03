From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zig in 22.11 fails tests on darwin
Date: Tue, 03 Jan 2023 15:39:13 +0000
Message-ID: <208890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208890
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to install ncdu on darwin, which depends on zig; it has started failing to build in recent nixpkgs on the 22.11 track, though.

### Steps To Reproduce
Steps to reproduce the behavior:
``` console
$ nix build --no-link github:NixOS/nixpkgs/39824d5562ea62deea20b63269a9cf80dfbf9401#zig
error: builder for '/nix/store/4426nv5r40vrdjg1lj2cg6x2nck74yw0-zig-0.9.1.drv' failed with exit code 134;
       last 10 log lines:
       > [ 98%] Built target zig0
       > [ 99%] Building self-hosted component /tmp/nix-build-zig-0.9.1.drv-0/source/build/zig1.o
       > [ 99%] Building CXX object CMakeFiles/zig.dir/src/stage1/empty.cpp.o
       > [100%] Linking CXX executable zig
       > [100%] Built target zig
       > buildPhase completed in 1 minutes 39 seconds
       > running tests
       > thread 13593915 panic: Darwin is handled separately via std.zig.system.darwin module
       > Unable to dump stack trace: debug info stripped
       > /nix/store/wvx7jrayxfmhfhmv76qmzm0mzsv35m1y-stdenv-darwin/setup: line 1407: 96923 Abort trap: 6           ./zig test --cache-dir "$TMPDIR" -I $src/test $src/test/behavior.zig
       For full logs, run 'nix log /nix/store/4426nv5r40vrdjg1lj2cg6x2nck74yw0-zig-0.9.1.drv'.
```
### Expected behavior

zig installs cleanly.

### Additional context
output of nix log
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/m6qmk4bmh8bavf7phxag5bybcx651gpx-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/5k7518qi98ifnx7rcknwn73wwjbkcjz0-rpath.patch
patching file lib/std/zig/system/NativeTargetInfo.zig
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/share/doc/zig -DCMAKE_INSTALL_INFODIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/012j4kxrj24pd43x51fs4ksjlaxnjbpm-clang-wrapper-11.1.0/bin/strip -DCMAKE_RANLIB=/nix/store/012j4kxrj24pd43x51fs4ksjlaxnjbpm-clang-wrapper-11.1.0/bin/ranlib -DCMAKE_AR=/nix/store/012j4kxrj24pd43x51fs4ksjlaxnjbpm-clang-wrapper-11.1.0/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/narlia3kjvx3kqkf3pdpl8qzp4l0vi9i-zig-0.9.1 -DCMAKE_SKIP_BUILD_RPATH=ON 
-- The C compiler identification is Clang 11.1.0
-- The CXX compiler identification is Clang 11.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/012j4kxrj24pd43x51fs4ksjlaxnjbpm-clang-wrapper-11.1.0/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/012j4kxrj24pd43x51fs4ksjlaxnjbpm-clang-wrapper-11.1.0/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mConfiguring zig version 0.9.1[0m
-- Found llvm: -lLLVM-13 (Required is at least version "13") 
-- Found clang: /nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangFrontendTool.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangCodeGen.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangFrontend.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangDriver.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangSerialization.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangSema.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangStaticAnalyzerFrontend.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangStaticAnalyzerCheckers.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangStaticAnalyzerCore.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangAnalysis.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangASTMatchers.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangAST.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangParse.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangSema.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangBasic.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangEdit.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangLex.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangARCMigrate.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangRewriteFrontend.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangRewrite.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangCrossTU.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangIndex.a;/nix/store/rinzl4ih7g2yjriardai9ax01q4jy1zm-clang-13.0.1-lib/lib/libclangToolingCore.a (Required is at least version "13") 
-- Found lld: /nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldDriver.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldMinGW.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldELF.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldCOFF.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldWasm.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldMachO.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldReaderWriter.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldCore.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldYAML.a;/nix/store/v0sri392c6hg1nn917430bvi9v3qyz1k-lld-13.0.1-lib/lib/liblldCommon.a (Required is at least version "13") 
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Configuring done
-- Generating done
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR

[0m
-- Build files have been written to: /tmp/nix-build-zig-0.9.1.drv-0/source/build
cmake: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j10 SHELL=/nix/store/kigsav1sxs4dlsnl19026sixzdalv20n-bash-5.1-p16/bin/bash
[  0%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_llvm-ar.cpp.o[0m
[  1%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_llvm.cpp.o[0m
[  2%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_clang_cc1as_main.cpp.o[0m
[  2%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/windows_sdk.cpp.o[0m
[  3%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_clang.cpp.o[0m
[  3%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_clang_cc1_main.cpp.o[0m
[  4%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_clang_driver.cpp.o[0m
[  5%] [32mBuilding C object CMakeFiles/opt_c_util.dir/src/stage1/parse_f128.c.o[0m
[  5%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/f128M_isSignalingNaN.c.o[0m
[  6%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_commonNaNToF128M.c.o[0m
[  6%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_commonNaNToF16UI.c.o[0m
[  7%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_commonNaNToF32UI.c.o[0m
[  8%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_commonNaNToF64UI.c.o[0m
[  8%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_f128MToCommonNaN.c.o[0m
[  8%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_f32UIToCommonNaN.c.o[0m
[  9%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_f16UIToCommonNaN.c.o[0m
[  9%] [32m[1mLinking C static library zigcpp/libopt_c_util.a[0m
[ 10%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_f64UIToCommonNaN.c.o[0m
[ 11%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_propagateNaNF128M.c.o[0m
[ 11%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/s_propagateNaNF16UI.c.o[0m
[ 11%] Built target opt_c_util
[ 12%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/8086/softfloat_raiseFlags.c.o[0m
[ 12%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_add.c.o[0m
[ 13%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_div.c.o[0m
[ 14%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_eq.c.o[0m
[ 14%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_eq_signaling.c.o[0m
[ 15%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_le.c.o[0m
[ 15%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_le_quiet.c.o[0m
[ 16%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_lt.c.o[0m
[ 17%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_lt_quiet.c.o[0m
[ 17%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_mul.c.o[0m
[ 18%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_mulAdd.c.o[0m
[ 19%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_rem.c.o[0m
[ 19%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_roundToInt.c.o[0m
[ 20%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_sqrt.c.o[0m
[ 20%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_sub.c.o[0m
[ 21%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_f16.c.o[0m
[ 22%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_f32.c.o[0m
[ 22%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_f64.c.o[0m
[ 23%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_i32.c.o[0m
[ 23%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_i32_r_minMag.c.o[0m
[ 24%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_i64.c.o[0m
[ 25%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_i64_r_minMag.c.o[0m
[ 25%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_ui32.c.o[0m
[ 26%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_ui32_r_minMag.c.o[0m
[ 26%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_ui64.c.o[0m
[ 27%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f128M_to_ui64_r_minMag.c.o[0m
[ 28%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_add.c.o[0m
[ 28%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_div.c.o[0m
[ 29%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_eq.c.o[0m
[ 30%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_isSignalingNaN.c.o[0m
[ 30%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_lt.c.o[0m
[ 31%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_mul.c.o[0m
[ 31%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_rem.c.o[0m
[ 32%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_roundToInt.c.o[0m
[ 33%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_sqrt.c.o[0m
[ 33%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_sub.c.o[0m
[ 34%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_to_f128M.c.o[0m
[ 34%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_to_f64.c.o[0m
[ 35%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f32_to_f128M.c.o[0m
[ 36%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f64_to_f128M.c.o[0m
[ 37%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f64_to_f16.c.o[0m
[ 37%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/i32_to_f128M.c.o[0m
[ 37%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_add256M.c.o[0m
[ 38%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_addComplCarryM.c.o[0m
[ 39%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_addCarryM.c.o[0m
[ 39%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_addF128M.c.o[0m
[ 40%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_addM.c.o[0m
[ 41%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_addMagsF32.c.o[0m
[ 41%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_addMagsF16.c.o[0m
[ 42%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_addMagsF64.c.o[0m
[ 42%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_approxRecip32_1.c.o[0m
[ 43%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_approxRecipSqrt32_1.c.o[0m
[ 43%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_approxRecip_1Ks.c.o[0m
[ 44%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_approxRecipSqrt_1Ks.c.o[0m
[ 45%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_compare128M.c.o[0m
[ 45%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_compare96M.c.o[0m
[ 46%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_countLeadingZeros16.c.o[0m
[ 47%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_countLeadingZeros32.c.o[0m
[ 48%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_countLeadingZeros8.c.o[0m
[ 48%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_countLeadingZeros64.c.o[0m
[ 48%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_eq128.c.o[0m
[ 49%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_isNaNF128M.c.o[0m
[ 50%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_invalidF128M.c.o[0m
[ 50%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_le128.c.o[0m
[ 51%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_lt128.c.o[0m
[ 51%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_mul128MTo256M.c.o[0m
[ 52%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_mul64To128M.c.o[0m
[ 53%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_mulAddF128M.c.o[0m
[ 53%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_mulAddF16.c.o[0m
[ 54%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_mulAddF32.c.o[0m
[ 55%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_mulAddF64.c.o[0m
[ 55%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_negXM.c.o[0m
[ 56%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_normRoundPackMToF128M.c.o[0m
[ 56%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_normRoundPackToF16.c.o[0m
[ 57%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_normRoundPackToF32.c.o[0m
[ 58%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_normRoundPackToF64.c.o[0m
[ 59%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_normSubnormalF16Sig.c.o[0m
[ 59%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_normSubnormalF128SigM.c.o[0m
[ 59%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_normSubnormalF32Sig.c.o[0m
[ 60%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_normSubnormalF64Sig.c.o[0m
[ 61%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_remStepMBy32.c.o[0m
[ 61%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundMToI64.c.o[0m
[ 62%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundMToUI64.c.o[0m
[ 62%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundPackMToF128M.c.o[0m
[ 63%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundPackToF16.c.o[0m
[ 64%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundPackToF32.c.o[0m
[ 64%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundPackToF64.c.o[0m
[ 65%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundToI32.c.o[0m
[ 65%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundToI64.c.o[0m
[ 66%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundToUI32.c.o[0m
[ 67%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_roundToUI64.c.o[0m
[ 67%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shiftLeftM.c.o[0m
[ 68%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shiftNormSigF128M.c.o[0m
[ 69%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shiftRightJam256M.c.o[0m
[ 69%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shiftRightJam32.c.o[0m
[ 70%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shiftRightJam64.c.o[0m
[ 70%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shiftRightJamM.c.o[0m
[ 71%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shiftRightM.c.o[0m
[ 72%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shortShiftLeft64To96M.c.o[0m
[ 72%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shortShiftLeftM.c.o[0m
[ 73%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shortShiftRightExtendM.c.o[0m
[ 73%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shortShiftRightJam64.c.o[0m
[ 74%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shortShiftRightJamM.c.o[0m
[ 75%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_shortShiftRightM.c.o[0m
[ 75%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_sub1XM.c.o[0m
[ 76%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_sub256M.c.o[0m
[ 76%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_subM.c.o[0m
[ 77%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_subMagsF16.c.o[0m
[ 77%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_subMagsF64.c.o[0m
[ 78%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_subMagsF32.c.o[0m
[ 79%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/f16_mulAdd.c.o[0m
[ 79%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/softfloat_state.c.o[0m
[ 80%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/s_tryPropagateNaNF128M.c.o[0m
[ 81%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/ui32_to_f128M.c.o[0m
[ 81%] [32mBuilding C object CMakeFiles/embedded_softfloat.dir/deps/SoftFloat-3e/source/ui64_to_f128M.c.o[0m
[ 82%] [32m[1mLinking C static library zigcpp/libembedded_softfloat.a[0m
[ 82%] Built target embedded_softfloat
[ 83%] [32m[1mLinking CXX static library zigcpp/libzigcpp.a[0m
[ 83%] Built target zigcpp
[ 83%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/buffer.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/astgen.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/heap.cpp.o[0m
[ 85%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/bigint.cpp.o[0m
[ 85%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/error.cpp.o[0m
[ 87%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/bigfloat.cpp.o[0m
[ 87%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/analyze.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/errmsg.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/dump_analysis.cpp.o[0m
[ 89%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/codegen.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/ir.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/ir_print.cpp.o[0m
[ 91%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/mem.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/os.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/parser.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/range_set.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/softfloat_ext.cpp.o[0m
[ 94%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/stage1.cpp.o[0m
[ 95%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/target.cpp.o[0m
[ 95%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/tokenizer.cpp.o[0m
[ 96%] [32mBuilding CXX object CMakeFiles/zigstage1.dir/src/stage1/util.cpp.o[0m
[ 97%] [32m[1mLinking CXX static library zigcpp/libzigstage1.a[0m
[ 97%] Built target zigstage1
[ 98%] [32mBuilding CXX object CMakeFiles/zig0.dir/src/stage1/zig0.cpp.o[0m
[ 98%] [32m[1mLinking CXX executable zig0[0m
[ 98%] Built target zig0
[ 99%] [34m[1mBuilding self-hosted component /tmp/nix-build-zig-0.9.1.drv-0/source/build/zig1.o[0m
[ 99%] [32mBuilding CXX object CMakeFiles/zig.dir/src/stage1/empty.cpp.o[0m
[100%] [32m[1mLinking CXX executable zig[0m
[100%] Built target zig
buildPhase completed in 1 minutes 39 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
thread 13593915 panic: Darwin is handled separately via std.zig.system.darwin module
Unable to dump stack trace: debug info stripped
/nix/store/wvx7jrayxfmhfhmv76qmzm0mzsv35m1y-stdenv-darwin/setup: line 1407: 96923 Abort trap: 6           ./zig test --cache-dir "$TMPDIR" -I $src/test $src/test/behavior.zig
```
### Notify maintainers

@aiotter @andrewrk @AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - channels(asf): `"darwin"`
 - nixpkgs: `/nix/store/y6hr8ndj9cw8g08jydim06j4w6sl9936-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208890
