From: "keldu" <keldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Thu, 16 Feb 2023 15:22:45 +0000
Message-ID: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655
X-GitHub-Login: keldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
During the configure phase the package hip produces a configuration error [0] and doesn't find clangrt.
Curiously enough, spack had a similar issue [2] in the past which apparently was fixed upstream in 5.3.0.
Therefore I think it's a problem in hip itself.
I'm using hip 5.3.1 through in the channel 22.11.

Sources: Later added at the end
[0] https://hydra.keldu.de/build/57/nixlog/235
[1] https://git.keldu.de/ginkgo-project/ginkgo-nix
[2] https://github.com/spack/spack/issues/33797

### Steps To Reproduce
Steps to reproduce the behavior:
1. (optional) Clone the repo [1].
2. Build the provided derivation and override according to the release.nix

### Expected behavior
clangrt is found during configure phase

### Notify maintainers
@lovesegfault
@Flakebi

# Appendix

[0] Log
```
unpacking sources
unpacking source archive /nix/store/9fhhgq1q13qk1scf6gy13if84j622ck2-source
source root is source
patching sources
applying patch /nix/store/wpcqa43fzspdb01h8qv7hr3cfzbzsx2q-ver_1_5_cmake.patch
patching file cmake/ginkgo.pc.in
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/share/doc/Ginkgo -DCMAKE_INSTALL_INFODIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/z47cl1x04j22kq9ikz1qxwr4hv8vqa72-ginkgo-hpc-1.5.0-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/z47cl1x04j22kq9ikz1qxwr4hv8vqa72-ginkgo-hpc-1.5.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/kj9542d93lhb0sw9ag5v60d2qzf503k1-rocm-llvm-wrapper-5.3.1/bin/strip -DCMAKE_RANLIB=/nix/store/kj9542d93lhb0sw9ag5v60d2qzf503k1-rocm-llvm-wrapper-5.3.1/bin/ranlib -DCMAKE_AR=/nix/store/kj9542d93lhb0sw9ag5v60d2qzf503k1-rocm-llvm-wrapper-5.3.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/ic4xhvr4gxhg2165b0k5axq8rd10k3mp-ginkgo-hpc-1.5.0 -DGINKGO_BUILD_TESTS=ON -DGINKGO_CUDA=OFF -DGINKGO_BUILD_BENCHMARKS=OFF -DGINKGO_BUILD_EXAMPLES=OFF -DGINKGO_BUILD_HWLOC=OFF -DGINKGO_BUILD_HIP=ON 
-- The C compiler identification is Clang 15.0.0
-- The CXX compiler identification is Clang 15.0.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/kj9542d93lhb0sw9ag5v60d2qzf503k1-rocm-llvm-wrapper-5.3.1/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/kj9542d93lhb0sw9ag5v60d2qzf503k1-rocm-llvm-wrapper-5.3.1/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found hipconfig: /nix/store/j9vknb7yczshpq4ax2gqmdrjpzylklqi-hip-5.3.1/bin/hipconfig
-- Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES) (Required is at least version "3.0")
-- Could NOT find OpenMP_CXX (missing: OpenMP_CXX_FLAGS OpenMP_CXX_LIB_NAMES) (Required is at least version "3.0")
-- Could NOT find OpenMP (missing: OpenMP_C_FOUND OpenMP_CXX_FOUND) (Required is at least version "3.0")
-- Could NOT find MPI_C (missing: MPI_C_LIB_NAMES MPI_C_HEADER_DIR MPI_C_WORKS) (Required is at least version "3.1")
-- Could NOT find MPI_CXX (missing: MPI_CXX_LIB_NAMES MPI_CXX_HEADER_DIR MPI_CXX_WORKS) (Required is at least version "3.1")
-- Could NOT find MPI (missing: MPI_C_FOUND MPI_CXX_FOUND) (Required is at least version "3.1")
-- Looking for a CUDA compiler
-- Looking for a CUDA compiler - NOTFOUND
-- HIP platform set to amd
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- hip::amdhip64 is SHARED_LIBRARY
-- Performing Test HIP_CLANG_SUPPORTS_PARALLEL_JOBS
-- Performing Test HIP_CLANG_SUPPORTS_PARALLEL_JOBS - Success
CMake Error at /nix/store/j9vknb7yczshpq4ax2gqmdrjpzylklqi-hip-5.3.1/lib/cmake/hip/hip-config.cmake:328 (message):
  clangrt builtins lib not found
Call Stack (most recent call first):
  cmake/hip.cmake:162 (find_package)
  CMakeLists.txt:99 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-ginkgo-hpc-1.5.0.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-ginkgo-hpc-1.5.0.drv-0/source/build/CMakeFiles/CMakeError.log".
```
[1] release.nix
```
{ ... }:
let
  pkgs = (import <nixpkgs>{
    config = {
      allowUnfree = true;
    };
  });
in
{
  ginkgo-project = {
    ginkgo = {
      reference = pkgs.callPackage ./derivation.nix {
        extraCmakeFlags = [
          "-DGINKGO_CUDA=OFF"
          "-DGINKGO_BUILD_BENCHMARKS=OFF"
          "-DGINKGO_BUILD_EXAMPLES=OFF"
          "-DGINKGO_BUILD_HWLOC=OFF"
        ];
      };
      cuda = pkgs.callPackage ./derivation.nix {
        extraCmakeFlags = [
          "-DGINKGO_CUDA=ON"
          "-DGINKGO_BUILD_BENCHMARKS=OFF"
          "-DGINKGO_BUILD_EXAMPLES=OFF"
          "-DGINKGO_BUILD_HWLOC=OFF"
        ];
        extraBuildInputs = [
          pkgs.cudatoolkit
        ];
      };
      hip = pkgs.callPackage ./derivation.nix {
        cppCompiler = pkgs.llvmPackages_rocm.clang;
        extraCmakeFlags = [
          "-DGINKGO_CUDA=OFF"
          "-DGINKGO_BUILD_BENCHMARKS=OFF"
          "-DGINKGO_BUILD_EXAMPLES=OFF"
          "-DGINKGO_BUILD_HWLOC=OFF"
          "-DGINKGO_BUILD_HIP=ON"
        ];
        extraBuildInputs = [
          pkgs.hip
          pkgs.rocthrust
        ]; 
      };
      omp = pkgs.callPackage ./derivation.nix {
        cppCompiler = pkgs.gcc12;
        extraCmakeFlags = [
          "-DGINKGO_CUDA=OFF"
          "-DGINKGO_BUILD_BENCHMARKS=OFF"
          "-DGINKGO_BUILD_EXAMPLES=OFF"
          "-DGINKGO_BUILD_HWLOC=OFF"
          "-DGINKGO_BUILD_OMP=ON"
        ];
        extraBuildInputs = [
        ]; 
      };
    };
  };
}
```
[1] derivation.nix
```
{ lib
, stdenvNoCC
, fetchFromGitHub
, cmake
, ninja
, gtest
, mold
, clang_14
, cppCompiler ? clang_14
, hwloc
, gflags
, rapidjson
, extraBuildInputs ? []
, extraCmakeFlags ? []
}:

let
  basename = "ginkgo-hpc";
  version = "1.5.0";
  cpp_c = cppCompiler;
  src = fetchFromGitHub {
    repo = "ginkgo";
    owner = "ginkgo-project";
    rev = "234594c92b58e2384dfb43c2d08e7f43e2b58e7a";
    sha256 = "eKQfuXnTMGgEzuksXzZE4QR5ILfVbw+dK9IsRdmalQc=";
  };
  extra_build_inputs = extraBuildInputs;
  base_cmake_flags = [
    "-DGINKGO_BUILD_TESTS=ON"
  ];
  extra_cmake_flags = extraCmakeFlags;
  native_build_inputs = [ 
    cmake
    ninja
    cpp_c
    mold
    gtest
  ];
  build_inputs = [
    gflags
    rapidjson
  ];
in stdenvNoCC.mkDerivation {
  pname = "${basename}";
  version = version;

  src = src;

  nativeBuildInputs = native_build_inputs;

  buildInputs = build_inputs ++ extra_build_inputs;

  cmakeFlags = base_cmake_flags ++ extra_cmake_flags;
  
  outputs = [ "out" "dev" ];

  patches = [
    ./ver_1_5_cmake.patch
  ];
}
```
[1] patch file
```
--- src/cmake/ginkgo.pc.in	2023-01-13 20:26:24.284236140 +0100
+++ src/cmake/ginkgo.pc.in.patched	2023-02-03 17:33:15.725065134 +0100
@@ -1,6 +1,6 @@
 prefix=@PKG_CMAKE_INSTALL_PREFIX@
-libdir=${prefix}/@GINKGO_INSTALL_LIBRARY_DIR@
-includedir=${prefix}/@GINKGO_INSTALL_INCLUDE_DIR@
+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
 
 Name: @CMAKE_PROJECT_NAME@
 Description: @Ginkgo_DESCRIPTION@
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216655
