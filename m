From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infer: Static Analysis suite by Facebook
Date: Tue, 30 Nov 2021 19:35:13 +0000
Message-ID: <148048.c982954605@nixpkgs.nixlore.dev>
In-Reply-To: <148048@nixpkgs.nixlore.dev>
References: <148048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148048#issuecomment-982954605
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infer uses a custom build of clang. I've tried building it, but one of the tests that happen as part of the build seem to fail. In particular, the custom clang-compiler seems to have issues linking against gcc/glibc.

default.nix
```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/b47fdcad07324a95e5a24ead3fc2465e7c870aaa.tar.gz") {} }:
let
  inferSrc = pkgs.fetchFromGitHub {
    owner = "facebook";
    repo = "infer";
    rev = "fcbdccbd03f59cf167ef789ad918ddd91066ae03";
    sha256 = "sha256-aa8jGeABa8Slu7ZOQWTxkTfhMEAAW8o/UqHOhJ2RlWQ=";
  };
  llvmArchive = builtins.fetchurl {
    url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-12.0.1/llvm-project-12.0.1.src.tar.xz";
    sha256 = "129cb25cd13677aad951ce5c2deb0fe4afc1e9d98950f53b51bdcfb5a73afa0e";
  };

in (with pkgs; stdenv.mkDerivation {
  name = "custom-clang";
  nativeBuildInputs = [
    pkg-config
    autoconf
    automake
    cmake
    perl
    python3
    libxml2
    libffi
    ncurses
    zlib
  ];
  phases = [ "installPhase" ];
  installPhase = ''
    mkdir -p "$out" && cd "$out"
    mkdir -p clang/src/download
    cp -r ${inferSrc}/facebook-clang-plugins/clang/* clang
    ln -s "${llvmArchive}" clang/src/download/llvm-project.src.tar.xz

    substituteInPlace clang/src/prepare_clang_src.sh \
      --replace "/bin/bash" "${bash}/bin/bash"

    substituteInPlace clang/setup.sh \
      --replace "/bin/bash" "${bash}/bin/bash"

    ./clang/src/prepare_clang_src.sh

    JOBS=24 ./clang/setup.sh
  '';
})
```
Error message
```
CMake Error at /nix/store/mnq9fvg9yqan4g1pgis01l0mqfkihpqs-cmake-3.21.2/share/cmake-3.21/Modules/CMakeTestCCompiler.cmake:69 (message):
  The C compiler

    "/build/clang-setup.zDbGkA/build/./bin/clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/clang-setup.zDbGkA/build/tools/clang/runtime/compiler-rt-bins/CMakeFiles/CMakeTmp
    
    Run Build Command(s):/nix/store/qzr7r4w5gm5m20afn2wz4vlv7ah4sr89-gnumake-4.3/bin/make -f Makefile cmTC_ae945/fast && make[3]: Entering directory '/build/clang-setup.zDbGkA/build/tools/clang/runtime/compiler-rt-bins/CMakeFiles/CMakeTmp'
    /nix/store/qzr7r4w5gm5m20afn2wz4vlv7ah4sr89-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_ae945.dir/build.make CMakeFiles/cmTC_ae945.dir/build
    make[4]: Entering directory '/build/clang-setup.zDbGkA/build/tools/clang/runtime/compiler-rt-bins/CMakeFiles/CMakeTmp'
    Building C object CMakeFiles/cmTC_ae945.dir/testCCompiler.c.o
    /build/clang-setup.zDbGkA/build/./bin/clang    -MD -MT CMakeFiles/cmTC_ae945.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_ae945.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_ae945.dir/testCCompiler.c.o -c /build/clang-setup.zDbGkA/build/tools/clang/runtime/compiler-rt-bins/CMakeFiles/CMakeTmp/testCCompiler.c
    Linking C executable cmTC_ae945
    /nix/store/mnq9fvg9yqan4g1pgis01l0mqfkihpqs-cmake-3.21.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_ae945.dir/link.txt --verbose=1
    /build/clang-setup.zDbGkA/build/./bin/clang CMakeFiles/cmTC_ae945.dir/testCCompiler.c.o -o cmTC_ae945 
    /nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: cannot find crt1.o: No such file or directory
    /nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: cannot find crti.o: No such file or directory
    /nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: cannot find crtbegin.o: No such file or directory
    /nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: cannot find -lgcc
    /nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: cannot find -lgcc
    clang-12: error: linker command failed with exit code 1 (use -v to see invocation)
    make[4]: *** [CMakeFiles/cmTC_ae945.dir/build.make:100: cmTC_ae945] Error 1
    make[4]: Leaving directory '/build/clang-setup.zDbGkA/build/tools/clang/runtime/compiler-rt-bins/CMakeFiles/CMakeTmp'
    make[3]: *** [Makefile:127: cmTC_ae945/fast] Error 2
    make[3]: Leaving directory '/build/clang-setup.zDbGkA/build/tools/clang/runtime/compiler-rt-bins/CMakeFiles/CMakeTmp'
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:10 (project)
```
