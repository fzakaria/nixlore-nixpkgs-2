From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM: cross compiled package set using llvm compilers
Date: Fri, 30 Apr 2021 21:35:55 +0000
Message-ID: <121323.c830413629@nixpkgs.nixlore.dev>
In-Reply-To: <121323@nixpkgs.nixlore.dev>
References: <121323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121323#issuecomment-830413629
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the cross stdenv with `useLLVM` was broken by 7869d1654517c028aa76fc1dedc9b5ac301a867a / #111487. This works only without that commit applied currently as `compiler-rt` can't find a lot of headers:
```
source root is compiler-rt-7.1.0.src
setting SOURCE_DATE_EPOCH to timestamp 1536221973 of file compiler-rt-7.1.0.src/lib/sanitizer_common/sanitizer_platform_limits_posix.cc
patching sources
applying patch /nix/store/4rvp5gzsq6kwdhv47ar1c0vlwgk5q7g5-glibc.patch
patching file lib/sanitizer_common/sanitizer_platform_limits_posix.cc
patching file lib/sanitizer_common/sanitizer_platform_limits_posix.h
applying patch /nix/store/3m53ki7pr92hacq8mghsldg1wc4wrifm-codesign.patch
patching file cmake/Modules/AddCompilerRT.cmake
Hunk #1 succeeded at 290 with fuzz 1 (offset 80 lines).
applying patch /nix/store/c8h9xw93vzvf7z4652xaafc86r9gjmwl-gnu-install-dirs.patch
patching file CMakeLists.txt
patching file cmake/Modules/AddCompilerRT.cmake
Hunk #1 succeeded at 470 (offset -8 lines).
Hunk #2 succeeded at 487 (offset -8 lines).
patching file cmake/Modules/CompilerRTDarwinUtils.cmake
patching file cmake/Modules/CompilerRTUtils.cmake
patching file cmake/base-config-ix.cmake
patching file include/CMakeLists.txt
patching file lib/dfsan/CMakeLists.txt
applying patch /nix/store/kx0gryhphc1vpmdq7zbxb87lncd61syj-crtbegin-and-end.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 30 (offset 1 line).
patching file cmake/Modules/AddCompilerRT.cmake
Hunk #5 succeeded at 316 with fuzz 1 (offset -8 lines).
patching file cmake/config-ix.cmake
Hunk #1 succeeded at 198 (offset -29 lines).
Hunk #2 succeeded at 442 (offset -33 lines).
Hunk #3 succeeded at 530 (offset -35 lines).
patching file lib/CMakeLists.txt
patching file lib/crt/CMakeLists.txt
patching file lib/crt/crtbegin.c
patching file lib/crt/crtend.c
patching file test/CMakeLists.txt
Hunk #1 succeeded at 79 (offset 6 lines).
patching file test/crt/CMakeLists.txt
patching file test/crt/dso_handle.cpp
patching file test/crt/lit.cfg
patching file test/crt/lit.site.cfg.in
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/share/doc/CompilerRT -DCMAKE_INSTALL_INFODIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/hi98b7950bkrff640ha2fp0nzqyfnxf7-compiler-rt-x86_64-unknown-linux-gnu-7.1.0-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/hi98b7950bkrff640ha2fp0nzqyfnxf7-compiler-rt-x86_64-unknown-linux-gnu-7.1.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/gpsnnrv33y6483z531afzak5ikz64pvf-llvm-binutils-7.1.0/bin/x86_64-unknown-linux-gnu-strip -DCMAKE_RANLIB=/nix/store/gpsnnrv33y6483z531afzak5ikz64pvf-llvm-binutils-7.1.0/bin/x86_64-unknown-linux-gnu-ranlib -DCMAKE_AR=/nix/store/gpsnnrv33y6483z531afzak5ikz64pvf-llvm-binutils-7.1.0/bin/x86_64-unknown-linux-gnu-ar -DCMAKE_C_COMPILER=x86_64-unknown-linux-gnu-clang -DCMAKE_CXX_COMPILER=x86_64-unknown-linux-gnu-clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/0mr8wiwhaw5n1cw0pa1cmzj6yqccjzc5-compiler-rt-x86_64-unknown-linux-gnu-7.1.0 -DCOMPILER_RT_OS_DIR= -DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON -DCMAKE_C_COMPILER_TARGET=x86_64-unknown-linux-gnu -DCMAKE_ASM_COMPILER_TARGET=x86_64-unknown-linux-gnu -DCOMPILER_RT_BUILD_SANITIZERS=OFF -DCOMPILER_RT_BUILD_XRAY=OFF -DCOMPILER_RT_BUILD_LIBFUZZER=OFF -DCOMPILER_RT_BUILD_PROFILE=OFF -DCMAKE_C_COMPILER_WORKS=ON -DCMAKE_CXX_COMPILER_WORKS=ON -DCOMPILER_RT_BAREMETAL_BUILD=ON -DCMAKE_SIZEOF_VOID_P=8 -DCOMPILER_RT_BUILD_BUILTINS=ON -DCMAKE_C_FLAGS=-nodefaultlibs -DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=x86_64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64
-- The C compiler identification is Clang 7.1.0
-- The CXX compiler identification is Clang 7.1.0
-- The ASM compiler identification is Clang
-- Found assembler: /nix/store/r2mlg4v3z069s1lhwm2c7pzrl266p4pf-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/bin/x86_64-unknown-linux-gnu-clang
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/r2mlg4v3z069s1lhwm2c7pzrl266p4pf-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/bin/x86_64-unknown-linux-gnu-clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/r2mlg4v3z069s1lhwm2c7pzrl266p4pf-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/bin/x86_64-unknown-linux-gnu-clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for unwind.h
-- Looking for unwind.h - not found
CMake Warning (dev) at CMakeLists.txt:65 (set):
  implicitly converting 'BOOLEAN' to 'STRING' type.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonInterp: /nix/store/9dpsjgansrn3851m1gn9qj54x399ic6k-python3-3.8.9/bin/python (found version "3.8.9")
-- Looking for fopen in c
-- Looking for fopen in c - found
-- Looking for __gcc_personality_v0 in gcc_s
-- Looking for __gcc_personality_v0 in gcc_s - found
-- Performing Test COMPILER_RT_HAS_NODEFAULTLIBS_FLAG
-- Performing Test COMPILER_RT_HAS_NODEFAULTLIBS_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FPIC_FLAG
-- Performing Test COMPILER_RT_HAS_FPIC_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FPIE_FLAG
-- Performing Test COMPILER_RT_HAS_FPIE_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FNO_BUILTIN_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_BUILTIN_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FNO_EXCEPTIONS_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_EXCEPTIONS_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FOMIT_FRAME_POINTER_FLAG
-- Performing Test COMPILER_RT_HAS_FOMIT_FRAME_POINTER_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FUNWIND_TABLES_FLAG
-- Performing Test COMPILER_RT_HAS_FUNWIND_TABLES_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FNO_STACK_PROTECTOR_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_STACK_PROTECTOR_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FNO_SANITIZE_SAFE_STACK_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_SANITIZE_SAFE_STACK_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FVISIBILITY_HIDDEN_FLAG
-- Performing Test COMPILER_RT_HAS_FVISIBILITY_HIDDEN_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FRTTI_FLAG
-- Performing Test COMPILER_RT_HAS_FRTTI_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FNO_RTTI_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_RTTI_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FFREESTANDING_FLAG
-- Performing Test COMPILER_RT_HAS_FFREESTANDING_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FNO_FUNCTION_SECTIONS_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_FUNCTION_SECTIONS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_STD_CXX11_FLAG
-- Performing Test COMPILER_RT_HAS_STD_CXX11_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FTLS_MODEL_INITIAL_EXEC
-- Performing Test COMPILER_RT_HAS_FTLS_MODEL_INITIAL_EXEC - Success
-- Performing Test COMPILER_RT_HAS_FNO_LTO_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_LTO_FLAG - Success
-- Performing Test COMPILER_RT_HAS_MSSE3_FLAG
-- Performing Test COMPILER_RT_HAS_MSSE3_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_MSSE4_2_FLAG
-- Performing Test COMPILER_RT_HAS_MSSE4_2_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SYSROOT_FLAG
-- Performing Test COMPILER_RT_HAS_SYSROOT_FLAG - Success
-- Performing Test COMPILER_RT_HAS_MCRC_FLAG
-- Performing Test COMPILER_RT_HAS_MCRC_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FVISIBILITY_INLINES_HIDDEN_FLAG
-- Performing Test COMPILER_RT_HAS_FVISIBILITY_INLINES_HIDDEN_FLAG - Success
-- Performing Test COMPILER_RT_HAS_GR_FLAG
-- Performing Test COMPILER_RT_HAS_GR_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_GS_FLAG
-- Performing Test COMPILER_RT_HAS_GS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_MT_FLAG
-- Performing Test COMPILER_RT_HAS_MT_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_Oy_FLAG
-- Performing Test COMPILER_RT_HAS_Oy_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_GLINE_TABLES_ONLY_FLAG
-- Performing Test COMPILER_RT_HAS_GLINE_TABLES_ONLY_FLAG - Success
-- Performing Test COMPILER_RT_HAS_G_FLAG
-- Performing Test COMPILER_RT_HAS_G_FLAG - Success
-- Performing Test COMPILER_RT_HAS_Zi_FLAG
-- Performing Test COMPILER_RT_HAS_Zi_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WALL_FLAG
-- Performing Test COMPILER_RT_HAS_WALL_FLAG - Success
-- Performing Test COMPILER_RT_HAS_WERROR_FLAG
-- Performing Test COMPILER_RT_HAS_WERROR_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WFRAME_LARGER_THAN_FLAG
-- Performing Test COMPILER_RT_HAS_WFRAME_LARGER_THAN_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WGLOBAL_CONSTRUCTORS_FLAG
-- Performing Test COMPILER_RT_HAS_WGLOBAL_CONSTRUCTORS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WC99_EXTENSIONS_FLAG
-- Performing Test COMPILER_RT_HAS_WC99_EXTENSIONS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WGNU_FLAG
-- Performing Test COMPILER_RT_HAS_WGNU_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WNON_VIRTUAL_DTOR_FLAG
-- Performing Test COMPILER_RT_HAS_WNON_VIRTUAL_DTOR_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WVARIADIC_MACROS_FLAG
-- Performing Test COMPILER_RT_HAS_WVARIADIC_MACROS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WUNUSED_PARAMETER_FLAG
-- Performing Test COMPILER_RT_HAS_WUNUSED_PARAMETER_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WCOVERED_SWITCH_DEFAULT_FLAG
-- Performing Test COMPILER_RT_HAS_WCOVERED_SWITCH_DEFAULT_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_W4_FLAG
-- Performing Test COMPILER_RT_HAS_W4_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WX_FLAG
-- Performing Test COMPILER_RT_HAS_WX_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4146_FLAG
-- Performing Test COMPILER_RT_HAS_WD4146_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4291_FLAG
-- Performing Test COMPILER_RT_HAS_WD4291_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4221_FLAG
-- Performing Test COMPILER_RT_HAS_WD4221_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4391_FLAG
-- Performing Test COMPILER_RT_HAS_WD4391_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4722_FLAG
-- Performing Test COMPILER_RT_HAS_WD4722_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4800_FLAG
-- Performing Test COMPILER_RT_HAS_WD4800_FLAG - Failed
-- Looking for __func__
-- Looking for __func__ - found
-- Looking for dlopen in dl
-- Looking for dlopen in dl - found
-- Looking for shm_open in rt
-- Looking for shm_open in rt - found
-- Looking for pow in m
-- Looking for pow in m - found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Looking for __cxa_throw in c++
-- Looking for __cxa_throw in c++ - found
-- Looking for __cxa_throw in stdc++
-- Looking for __cxa_throw in stdc++ - found
-- Compiler-RT supported architectures: x86_64
-- Performing Test COMPILER_RT_HAS_STD_C11_FLAG
-- Performing Test COMPILER_RT_HAS_STD_C11_FLAG - Success
-- Performing Test COMPILER_RT_HAS_VISIBILITY_HIDDEN_FLAG
-- Performing Test COMPILER_RT_HAS_VISIBILITY_HIDDEN_FLAG - Success
-- Performing Test COMPILER_RT_HAS_OMIT_FRAME_POINTER_FLAG
-- Performing Test COMPILER_RT_HAS_OMIT_FRAME_POINTER_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FREESTANDING_FLAG
-- Performing Test COMPILER_RT_HAS_FREESTANDING_FLAG - Success
-- Performing Test COMPILER_RT_HAS_XRAY_COMPILER_FLAG
-- Performing Test COMPILER_RT_HAS_XRAY_COMPILER_FLAG - Success
-- Performing Test COMPILER_RT_HAS_ATOMIC_KEYWORD
-- Performing Test COMPILER_RT_HAS_ATOMIC_KEYWORD - Success
-- Builtin supported architectures: x86_64
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/compiler-rt-7.1.0.src/build
cmake: enabled parallel building
building
build flags: -j64 -l64 SHELL=/nix/store/37ansr3hf25x7jklhli5z8gfzqn2q6z6-bash-4.4-p23/bin/bash
Scanning dependencies of target clang_rt.crtbegin_shared-x86_64
Scanning dependencies of target clang_rt.crtend_shared-x86_64
Scanning dependencies of target clang_rt.crtbegin-x86_64
Scanning dependencies of target clang_rt.crtend-x86_64
Scanning dependencies of target compiler-rt-headers
Scanning dependencies of target clang_rt.builtins-x86_64
[  1%] Building C object clang_rt.crtbegin_shared-x86_64.o
[  2%] Building C object clang_rt.crtend_shared-x86_64.o
[  2%] Building C object clang_rt.crtbegin-x86_64.o
[  2%] Built target compiler-rt-headers
[  3%] Building C object clang_rt.crtend-x86_64.o
[  4%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatdidf.c.o
[  4%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatdixf.c.o
[  5%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatdisf.c.o
[  6%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatundisf.S.o
[  7%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/absvdi2.c.o
[  8%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatundidf.S.o
[  8%] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatundixf.S.o
[  8%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/absvti2.c.o
[  9%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addsf3.c.o
[ 10%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/absvsi2.c.o
[ 11%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/adddf3.c.o
[ 12%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addtf3.c.o
[ 13%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addvsi3.c.o
[ 14%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addvti3.c.o
[ 14%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addvdi3.c.o
[ 14%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/apple_versioning.c.o
[ 15%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ashldi3.c.o
[ 15%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ashrdi3.c.o
[ 16%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ashlti3.c.o
[ 17%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ashrti3.c.o
[ 18%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/clzsi2.c.o
[ 18%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/clzdi2.c.o
[ 19%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/bswapdi2.c.o
[ 20%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/bswapsi2.c.o
[ 20%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cmpdi2.c.o
[ 21%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/clzti2.c.o
[ 22%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/comparedf2.c.o
[ 22%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/comparesf2.c.o
[ 23%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cmpti2.c.o
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
[ 24%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ctzdi2.c.o
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
[ 25%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ctzsi2.c.o
[ 26%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ctzti2.c.o
[ 26%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divdc3.c.o
[ 27%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divdf3.c.o
[ 28%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divdi3.c.o
[ 28%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divmoddi4.c.o
[ 29%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divsc3.c.o
[ 30%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divmodsi4.c.o
[ 30%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divsf3.c.o
[ 31%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divsi3.c.o
[ 32%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divtf3.c.o
[ 32%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divtc3.c.o
[ 33%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/extendsfdf2.c.o
[ 33%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ffsdi2.c.o
[ 34%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/extendhfsf2.c.o
[ 35%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divti3.c.o
[ 35%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixdfdi.c.o
[ 36%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ffsti2.c.o
[ 37%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixdfsi.c.o
[ 38%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ffssi2.c.o
[ 38%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixsfsi.c.o
[ 39%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixsfdi.c.o
[ 40%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixdfti.c.o
[ 41%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixsfti.c.o
[ 42%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunsdfdi.c.o
[ 42%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunsdfsi.c.o
[ 43%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunsdfti.c.o
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: [ 44%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunssfdi.c.o
argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7clang-7: : warning: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]

/build/compiler-rt-7.1.0.src/lib/crt/crtend.c:11:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
clang-7clang-7: : warning: clang-7warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]:
argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]warning:
argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: clang-7warning: : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]warning:
argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7clang-7clang-7: : : clang-7warningwarningwarning: : : : warningargument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]:


argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
/build/compiler-rt-7.1.0.src/lib/crt/crtbegin.c:11:10: fatal error: 'stddef.h' file not found
#include <stddef.h>
         ^~~~~~~~~~
/build/compiler-rt-7.1.0.src/lib/crt/crtbegin.c:11/build/compiler-rt-7.1.0.src/lib/crt/crtend.c::1011:: 10: fatal error: fatal error: 'stddef.h' file not found
'stdint.h' file not found
#include <stddef.h>#include <stdint.h>

         ^~~~~~~~~~         ^~~~~~~~~~

1 error generated.
1 error generated.
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning1 error generated.
: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
1 error generated.
clang-7clang-7: : warningwarning: : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]

clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
[ 44%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunssfsi.c.o
[ 45%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunssfti.c.o
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: make[2]: *** [lib/crt/CMakeFiles/clang_rt.crtend_shared-x86_64.dir/build.make:80: lib/clang_rt.crtend_shared-x86_64.o] Error 1
warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
make[1]: *** [CMakeFiles/Makefile2:672: lib/crt/CMakeFiles/clang_rt.crtend_shared-x86_64.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7clang-7: : warningwarning: : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]

make[2]: *** [lib/crt/CMakeFiles/clang_rt.crtend-x86_64.dir/build.make:80: lib/clang_rt.crtend-x86_64.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:753: lib/crt/CMakeFiles/clang_rt.crtend-x86_64.dir/all] Error 2
make[2]: *** [lib/crt/CMakeFiles/clang_rt.crtbegin-x86_64.dir/build.make:80: lib/clang_rt.crtbegin-x86_64.o] Error 1
make[2]: *** [lib/crt/CMakeFiles/clang_rt.crtbegin_shared-x86_64.dir/build.make:80: lib/clang_rt.crtbegin_shared-x86_64.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:699: lib/crt/CMakeFiles/clang_rt.crtbegin-x86_64.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:838: lib/crt/CMakeFiles/clang_rt.crtbegin_shared-x86_64.dir/all] Error 2
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7clang-7clang-7: : : warningwarningwarning: : : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]


clang-7clang-7: : warningwarning: : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]

clang-7clang-7: : warningwarning: : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
[ 46%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/floatsidf.c.o
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/x86_64/floatdidf.c:9:
/build/compiler-rt-7.1.0.src/lib/builtins/x86_64/../int_lib.h:68:12clang-7::  fatal errorwarning: : 'limits.h' file not foundargument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]

#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/x86_64/floatdisf.c:7:
/build/compiler-rt-7.1.0.src/lib/builtins/x86_64/../int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ashldi3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
clang-7clang-7: : warningwarning: : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]

clang-7clang-7: : warningwarning: : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]

1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/adddf3.c:16:
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fp_add_impl.inc:15:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ashlti3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/absvdi2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not foundIn file included from
/build/compiler-rt-7.1.0.src/lib/builtins/addtf3.c:16:
#  include <limits.h>
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:           ^~~~~~~~~~24
:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
1 error generated.
[ 47%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/floatsisf.c.o
1 error generated.
1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ashrti3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not foundIn file included from In file included from /build/compiler-rt-7.1.0.src/lib/builtins/absvsi2.c/build/compiler-rt-7.1.0.src/lib/builtins/addvti3.c:
:1515:
:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h::6868::1212:#  include <limits.h>:
            ^~~~~~~~~~fatal error
fatal error: : 'limits.h' file not found'limits.h' file not found

#  include <limits.h>#  include <limits.h>

           ^~~~~~~~~~           ^~~~~~~~~~

[ 47%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/floattidf.c.o
1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/x86_64/floatdixf.c:9:
/build/compiler-rt-7.1.0.src/lib/builtins/x86_64/../int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
1 error generated.
1 error generated.
1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/clzdi2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>clang-7
:            ^~~~~~~~~~
warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/cmpdi2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~In file included from
/build/compiler-rt-7.1.0.src/lib/builtins/bswapsi2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
1 error generated1.
 error generated.
1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/clzsi2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: clang-7fatal error: : 'limits.h' file not foundwarning
: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
clang-7clang-7: make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:82: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatdidf.c.o] Error 1
: warningwarning: : argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]make[2]: *** Waiting for unfinished jobs....


make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:95: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatdisf.c.o] Error 1
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ashrdi3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/addvdi3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
1 error generated.
In file included from In file included from /build/compiler-rt-7.1.0.src/lib/builtins/comparesf2.c/build/compiler-rt-7.1.0.src/lib/builtins/comparedf2.c::4141:
:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h::2424::1010::  fatal errorfatal error: : 'stdint.h' file not found
'stdint.h' file not found
#include <stdint.h>#include <stdint.h>

         ^~~~~~~~~~         ^~~~~~~~~~

In file included from /build/compiler-rt-7.1.0.src/lib/builtins/addsf3.c:16:
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fp_add_impl.inc:15:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/addvsi3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12In file included from :/build/compiler-rt-7.1.0.src/lib/builtins/bswapdi2.c :15:
fatal error: /build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:'limits.h' file not found68:
12: fatal error: 'limits.h' file not found#  include <limits.h>

           ^~~~~~~~~~
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ctzdi2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
1 error generated1.
 error generated.
1 error generated.
1 error generated.
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:136: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/absvdi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:175: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/adddf3.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:201: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addtf3.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:266: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ashldi3.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:279: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ashlti3.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:305: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ashrti3.c.o] Error 1
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
1 error generated.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:240: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addvti3.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/cmpti2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
In file included from #  include <limits.h>/build/compiler-rt-7.1.0.src/lib/builtins/divdf3.c
           ^~~~~~~~~~
:20:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:149: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/absvsi2.c.o] Error 1
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ctzsi2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:108: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/x86_64/floatdixf.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/clzti2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
1 error generated1.
 error generated.
1 error generated.
1 error generated.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:383: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cmpdi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:344: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/clzdi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:331: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/bswapsi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:357: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/clzsi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:292: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ashrdi3.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:214: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addvdi3.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/divmodsi4.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/absvti2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
1 error generated.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:318: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/bswapdi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:422: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/comparesf2.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ffsdi2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/divsi3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:435: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ctzdi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:227: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addvsi3.c.o] Error 1
11 error generated error.
 generated.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:188: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/addsf3.c.o] Error 1
In file included from make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:409: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/comparedf2.c.o] Error 1
/build/compiler-rt-7.1.0.src/lib/builtins/extendsfdf2.c:13:
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fp_extend_impl.inc:39:
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fp_extend.h:17:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>In file included from
/build/compiler-rt-7.1.0.src/lib/builtins/divdi3.c:           ^~~~~~~~~~15
:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/divmoddi4.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: 1fatal error error:  generated.
'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ctzti2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
11 error error generated generatedIn file included from .
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:370: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/clzti2.c.o] Error 1
.
/build/compiler-rt-7.1.0.src/lib/builtins/divsf3.c:20:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:448: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ctzsi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:396: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/cmpti2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:487: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divdf3.c.o] Error 1
1 error generated.
1 error generated.
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/divdc3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/divsc3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:526: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divmodsi4.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/ffsti2.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:162: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/absvti2.c.o] Error 1
clang-7: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
11 error error generated generated.
.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:643: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ffsdi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:565: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divsi3.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:500: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divdi3.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:461: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ctzti2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:513: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divmoddi4.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/extendhfsf2.c:13:
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fp_extend_impl.inc:39:
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fp_extend.h:17:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:617: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/extendsfdf2.c.o] Error 1
#  include <limits.h>
           ^~~~~~~~~~
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixdfdi.c:12:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:552: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divsf3.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixdfsi.c:12:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:669: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ffsti2.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/divtc3.c:15:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:12: fatal error: 'limits.h' file not found
#  include <limits.h>
           ^~~~~~~~~~
1 error generated.
1 error generated.
1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixdfti.c:11:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:68:In file included from 12/build/compiler-rt-7.1.0.src/lib/builtins/divtf3.c:: 20:
1fatal error error: /build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h generated:.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:539: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divsc3.c.o] Error 1
24'limits.h' file not found:10
: #  include <limits.h>fatal error
:            ^~~~~~~~~~
'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:474: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divdc3.c.o] Error 1
1 error generated.
1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixunsdfdi.c:12:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
In file included from In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixunssfdi.c/build/compiler-rt-7.1.0.src/lib/builtins/divti3.c#include <stdint.h>::
1215:
:
         ^~~~~~~~~~/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:24::6810::12 : fatal error: fatal error: 'stdint.h' file not found'limits.h' file not found

#include <stdint.h>#  include <limits.h>

         ^~~~~~~~~~           ^~~~~~~~~~

1 error generated.
1 error generated.
1 error generated.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:682: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixdfdi.c.o] Error 1
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixsfsi.c:12:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10In file included from :/build/compiler-rt-7.1.0.src/lib/builtins/fixsfti.c :11:
fatal error: /build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h:'stdint.h' file not found68:
12: fatal error: #include <stdint.h>'limits.h' file not found

         ^~~~~~~~~~
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:630: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/extendhfsf2.c.o] Error 1
#  include <limits.h>
           ^~~~~~~~~~
In file included from In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixunsdfsi.c/build/compiler-rt-7.1.0.src/lib/builtins/fixsfdi.c::1212:
:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h24::2410::10 : fatal error: fatal error1:  error generated'stdint.h' file not found.
'stdint.h' file not found

#include <stdint.h>#include <stdint.h>

         ^~~~~~~~~~         ^~~~~~~~~~

make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:695: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixdfsi.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:708: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixdfti.c.o] Error 1
In file included from In file included from make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:578: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divtc3.c.o] Error 1
/build/compiler-rt-7.1.0.src/lib/builtins/ffssi2.c/build/compiler-rt-7.1.0.src/lib/builtins/fixunsdfti.c::1511:
:
/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h/build/compiler-rt-7.1.0.src/lib/builtins/int_lib.h::6868::1212::  fatal errorfatal error: : 'limits.h' file not found'limits.h' file not found

#  include <limits.h>#  include <limits.h>

           ^~~~~~~~~~           ^~~~~~~~~~

1 error generated.
1 error generated.
1 error generated.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:604: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divtf3.c.o] Error 1
1 error1 generated error.
 generated.
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:591: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/divti3.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:799: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunssfdi.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:760: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunsdfdi.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:747: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixsfti.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:656: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/ffssi2.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:786: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunsdfti.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:734: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixsfsi.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:773: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixunsdfsi.c.o] Error 1
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/build.make:721: lib/builtins/CMakeFiles/clang_rt.builtins-x86_64.dir/fixsfdi.c.o] Error 1
clang-7: warning: clang-7: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixunssfsi.c:16:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
#include <stdint.h>
         ^~~~~~~~~~
1 error generated.
In file included from /build/compiler-rt-7.1.0.src/lib/builtins/fixunssfti.c:16:
/build/compiler-rt-7.1.0.src/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
```
