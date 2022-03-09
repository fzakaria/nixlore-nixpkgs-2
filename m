From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: enable RLBox sandboxing
Date: Wed, 09 Mar 2022 18:43:02 +0000
Message-ID: <163484.c1063242158@nixpkgs.nixlore.dev>
In-Reply-To: <163484@nixpkgs.nixlore.dev>
References: <163484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163484#issuecomment-1063242158
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to link wasm32 binaries.

```
CMake Error at /nix/store/sgsvy949kd2sr2vsxcffz5jkv855rmib-cmake-3.22.2/share/cmake-3.22/Modules/CMakeTestCCompiler.cmake:69 (message):
  The C compiler

    "/nix/store/lmnvxwbzh8nbxls0i8604bjk6pv5fygg-wasm32-unknown-wasi-clang-wrapper-8.0.1/bin/wasm32-unknown-wasi-clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/libcxxabi-8.0.1.src/build/CMakeFiles/CMakeTmp
    
    Run Build Command(s):/nix/store/is8wg3j77z9ndpsvkm85sfbrlvvqd66l-gnumake-4.3/bin/make -f Makefile cmTC_387d9/fast && /nix/store/is8wg3j77z9ndpsvkm85sfbrlvvqd66l-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_387d9.dir/build.make CMakeFiles/cmTC_387d9.dir/build
    make[1]: Entering directory '/build/libcxxabi-8.0.1.src/build/CMakeFiles/CMakeTmp'
    Building C object CMakeFiles/cmTC_387d9.dir/testCCompiler.c.obj
    /nix/store/lmnvxwbzh8nbxls0i8604bjk6pv5fygg-wasm32-unknown-wasi-clang-wrapper-8.0.1/bin/wasm32-unknown-wasi-clang    -MD -MT CMakeFiles/cmTC_387d9.dir/testCCompiler.c.obj -MF CMakeFiles/cmTC_387d9.dir/testCCompiler.c.obj.d -o CMakeFiles/cmTC_387d9.dir/testCCompiler.c.obj -c /build/libcxxabi-8.0.1.src/build/CMakeFiles/CMakeTmp/testCCompiler.c
    clang-8: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
    Linking C executable cmTC_387d9
    /nix/store/sgsvy949kd2sr2vsxcffz5jkv855rmib-cmake-3.22.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_387d9.dir/link.txt --verbose=1
    /nix/store/lmnvxwbzh8nbxls0i8604bjk6pv5fygg-wasm32-unknown-wasi-clang-wrapper-8.0.1/bin/wasm32-unknown-wasi-clang CMakeFiles/cmTC_387d9.dir/testCCompiler.c.obj -o cmTC_387d9 
    wasm32-unknown-wasi-wasm-ld: error: /nix/store/fi3903r6zj9psp8c9ry6llq0lw0j9fv2-wasilibc-static-wasm32-unknown-wasi-unstable-2021-09-23/lib/libc.a(dlmalloc.o): Bad section type
    clang-8: error: lld command failed with exit code 1 (use -v to see invocation)
    make[1]: *** [CMakeFiles/cmTC_387d9.dir/build.make:100: cmTC_387d9] Error 1
    make[1]: Leaving directory '/build/libcxxabi-8.0.1.src/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:127: cmTC_387d9/fast] Error 2
```
