From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: Fix build by passing resource dir
Date: Fri, 07 May 2021 18:50:16 +0000
Message-ID: <122044.c834689868@nixpkgs.nixlore.dev>
In-Reply-To: <122044@nixpkgs.nixlore.dev>
References: <122044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122044#issuecomment-834689868
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is breaking `lldClangNoLibcxx` in funky ways. When compiling `libunwind` with `useLLVM` it can't produce a test executable (because it expects libclang builtins in the resource root?!):

```
unpacking source archive /nix/store/niqzqgb6jk2kx7r3kmj8x0955hvq4vfg-libunwind-7.1.0.src.tar.xz
source root is libunwind-7.1.0.src
setting SOURCE_DATE_EPOCH to timestamp 1533714631 of file libunwind-7.1.0.src/src/UnwindLevel1.c
patching sources
applying patch /nix/store/fvs9ycl69pjzc3p00b7n93vxcsm35vbr-gnu-install-dirs.patch
patching file CMakeLists.txt
patching file src/CMakeLists.txt
applying patch /nix/store/klllgkw0ib1pxxwr0y7y37di1n3pcsfl-34a45c630d4c79af403661d267db42fbe7de1178.patch
patching file src/libunwind.cpp
Hunk #1 succeeded at 15 (offset 1 line).
Hunk #2 succeeded at 119 (offset -1 lines).
Hunk #3 succeeded at 143 (offset -1 lines).
applying patch /nix/store/vzkisxyvrfjjmw2vsdrrjph92p0bc7iz-e050272d2eb57eb4e56a37b429a61df2ebb8aa3e.patch
patching file src/UnwindCursor.hpp
Hunk #1 succeeded at 12 (offset 1 line).
patching file src/libunwind.cpp
Hunk #1 succeeded at 12 (offset 1 line).
Hunk #2 succeeded at 24 (offset 1 line).
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/share/doc/libunwind -DCMAKE_INSTALL_INFODIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/1qlh5i9b548a365g30f9krxh11cgj5iq-llvm-binutils-7.1.0/bin/x86_64-unknown-linux-gnu-strip -DCMAKE_RANLIB=/nix/store/1qlh5i9b548a365g30f9krxh11cgj5iq-llvm-binutils-7.1.0/bin/x86_64-unknown-linux-gnu-ranlib -DCMAKE_AR=/nix/store/1qlh5i9b548a365g30f9krxh11cgj5iq-llvm-binutils-7.1.0/bin/x86_64-unknown-linux-gnu-ar -DCMAKE_C_COMPILER=x86_64-unknown-linux-gnu-clang -DCMAKE_CXX_COMPILER=x86_64-unknown-linux-gnu-clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/fvg1fnj1cxfxn24fgvq8f2s80nb30aah-libunwind-x86_64-unknown-linux-gnu-7.1.0 -DLIBUNWIND_HAS_NOSTDINCXX_FLAG=ON -DLLVM_ENABLE_LIBCXX=ON -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=x86_64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64
-- The C compiler identification is Clang 7.1.0
-- The CXX compiler identification is Clang 7.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/lkwrba0gqr342zakhii3i97k9lyj52v7-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/bin/x86_64-unknown-linux-gnu-clang
-- Check for working C compiler: /nix/store/lkwrba0gqr342zakhii3i97k9lyj52v7-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/bin/x86_64-unknown-linux-gnu-clang - broken
CMake Error at /nix/store/yb03if8wrzdzd4f4rnmaxkj7mr58l0w5-cmake-3.19.7/share/cmake-3.19/Modules/CMakeTestCCompiler.cmake:66 (message):
  The C compiler

    "/nix/store/lkwrba0gqr342zakhii3i97k9lyj52v7-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/bin/x86_64-unknown-linux-gnu-clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/libunwind-7.1.0.src/build/CMakeFiles/CMakeTmp

    Run Build Command(s):/nix/store/8psvlkcgbzlwvazx7w8vnxpf16big6gh-gnumake-4.3/bin/make cmTC_7635a/fast && /nix/store/8psvlkcgbzlwvazx7w8vnxpf16big6gh-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_7635a.dir/build.make CMakeFiles/cmTC_7635a.dir/build
    make[1]: Entering directory '/build/libunwind-7.1.0.src/build/CMakeFiles/CMakeTmp'
    Building C object CMakeFiles/cmTC_7635a.dir/testCCompiler.c.o
    /nix/store/lkwrba0gqr342zakhii3i97k9lyj52v7-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/bin/x86_64-unknown-linux-gnu-clang    -o CMakeFiles/cmTC_7635a.dir/testCCompiler.c.o -c /build/libunwind-7.1.0.src/build/CMakeFiles/CMakeTmp/testCCompiler.c
    clang-7: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
    clang-7: warning: argument unused during compilation: '-nostdlib++' [-Wunused-command-line-argument]
    Linking C executable cmTC_7635a
    /nix/store/yb03if8wrzdzd4f4rnmaxkj7mr58l0w5-cmake-3.19.7/bin/cmake -E cmake_link_script CMakeFiles/cmTC_7635a.dir/link.txt --verbose=1
    /nix/store/lkwrba0gqr342zakhii3i97k9lyj52v7-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/bin/x86_64-unknown-linux-gnu-clang CMakeFiles/cmTC_7635a.dir/testCCompiler.c.o -o cmTC_7635a
    clang-7: warning: argument unused during compilation: '-nostdlib++' [-Wunused-command-line-argument]
    x86_64-unknown-linux-gnu-ld: error: cannot open crtbegin.o: No such file or directory
    x86_64-unknown-linux-gnu-ld: error: cannot open /nix/store/lkwrba0gqr342zakhii3i97k9lyj52v7-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/resource-root/lib/linux/libclang_rt.builtins-x86_64.a: No such file or directory
    x86_64-unknown-linux-gnu-ld: error: cannot open /nix/store/lkwrba0gqr342zakhii3i97k9lyj52v7-x86_64-unknown-linux-gnu-clang-wrapper-7.1.0/resource-root/lib/linux/libclang_rt.builtins-x86_64.a: No such file or directory
    x86_64-unknown-linux-gnu-ld: error: cannot open crtend.o: No such file or directory
    clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
    make[1]: *** [CMakeFiles/cmTC_7635a.dir/build.make:106: cmTC_7635a] Error 1
    make[1]: Leaving directory '/build/libunwind-7.1.0.src/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:140: cmTC_7635a/fast] Error 2





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:19 (project)


-- Configuring incomplete, errors occurred!
See also "/build/libunwind-7.1.0.src/build/CMakeFiles/CMakeOutput.log".
See also "/build/libunwind-7.1.0.src/build/CMakeFiles/CMakeError.log".
```
