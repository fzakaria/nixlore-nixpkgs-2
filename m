From: "keldu" <keldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Fri, 13 Oct 2023 12:22:01 +0000
Message-ID: <216655.c1761427394@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-1761427394
X-GitHub-Login: keldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So. I came back around to this issue.

default.nix
```
{ pkgs ? import <nixpkgs> {} }:

{
  vanilla = pkgs.callPackage ./derivation.nix {};

  hip = pkgs.callPackage ./derivation.nix {
    hipSupport = true;
  };
}
```
derivation.nix
```
keldu@magni0 ~/w/g/nix-ginkgo (master)> cat derivation.nix
{ lib
, stdenv
, fetchFromGitHub
, cmake
, ninja
, gtest
, mold
, clang
, cppCompiler ? clang
, hwloc
, gflags
, rapidjson

## optional backends
, hipSupport ? false, hip, hipsparse, hipblas, rocthrust, rocrand
, cudaSupport ? false, cudatoolkit
, ompSupport ? false
, mpiSupport ? false
}:

let
  basename = "ginkgo-hpc";
  version = "1.6.0";
  cpp_c = cppCompiler;
  src = fetchFromGitHub {
    repo = "ginkgo";
    owner = "ginkgo-project";
    rev = "1f1ed46e724334626f016f105213c047e16bc1ae";
    sha256 = "uKUxlNlUe4HaPawEno9C57D5EFz63RB+Ei4HoIgyYjM=";
  };
  base_cmake_flags = [
    "-DGINKGO_BUILD_TESTS=OFF"
    "-DGINKGO_BUILD_BENCHMARKS=OFF"
    "-DGINKGO_BUILD_EXAMPLES=OFF"
    "-DGINKGO_BUILD_HWLOC=OFF"
  ];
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
  ]
  ++ lib.optional cudaSupport cudatoolkit
  ++ lib.optional hipSupport [ hip hipsparse hipblas rocrand rocthrust ];
in stdenv.mkDerivation {
  pname = "${basename}";
  version = version;

  src = src;

  nativeBuildInputs = native_build_inputs;

  buildInputs = build_inputs;

  shellHook = lib.optional hipSupport ''
    export HIP_PATH="${hip}/lib/cmake/hip"
  '';

  cmakeFlags = base_cmake_flags
    ++ lib.optional cudaSupport [
      "-DGINKGO_BUILD_CUDA=ON"
    ]
    ++ lib.optional (!cudaSupport) [
      "-DGINKGO_BUILD_CUDA=OFF"
    ]
    ++ lib.optional hipSupport [
      "-DGINKGO_BUILD_HIP=ON"
    ]
    ++ lib.optional (!hipSupport) [
      "-DGINKGO_BUILD_HIP=OFF"
    ]
    ++ lib.optional ompSupport [
      "-DGINKGO_BUILD_OMP=ON"
    ]
    ++ lib.optional (!ompSupport) [
      "-DGINKGO_BUILD_OMP=OFF"
    ]
    ++ lib.optional mpiSupport [
      "-DGINKGO_BUILD_MPI=ON"
    ]
    ++ lib.optional (!mpiSupport) [
      "-DGINKGO_BUILD_MPI=OFF"
    ];

  outputs = [ "out" "dev" ];

  doCheck = false;

  patches = [
  ];
}
```
Also `nix-build -A hip`
```
keldu@magni0 ~/w/g/nix-ginkgo (master)> nix-build -A hip
this derivation will be built:
  /nix/store/j8yv2k319zqb78h9f072pgglhri0ihzj-ginkgo-hpc-1.6.0.drv
building '/nix/store/j8yv2k319zqb78h9f072pgglhri0ihzj-ginkgo-hpc-1.6.0.drv'...
unpacking sources
unpacking source archive /nix/store/w2s864lrlg990b46y6qjvcwaxxwq8vis-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/share/doc/Ginkgo -DCMAKE_INSTALL_INFODIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/zzp6bwlhx3zm70ld17l9sd50jwgn514x-ginkgo-hpc-1.6.0-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zzp6bwlhx3zm70ld17l9sd50jwgn514x-ginkgo-hpc-1.6.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/4cf7j3ybn6wd4xs97n95pwzznv7jlpxr-clang-wrapper-11.1.0/bin/strip -DCMAKE_RANLIB=/nix/store/4cf7j3ybn6wd4xs97n95pwzznv7jlpxr-clang-wrapper-11.1.0/bin/ranlib -DCMAKE_AR=/nix/store/4cf7j3ybn6wd4xs97n95pwzznv7jlpxr-clang-wrapper-11.1.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/x4qjqmf28cw5fka5kz6mac9wjcbf4vrx-ginkgo-hpc-1.6.0 -DGINKGO_BUILD_TESTS=OFF -DGINKGO_BUILD_BENCHMARKS=OFF -DGINKGO_BUILD_EXAMPLES=OFF -DGINKGO_BUILD_HWLOC=OFF -DGINKGO_BUILD_CUDA=OFF -DGINKGO_BUILD_HIP=ON -DGINKGO_BUILD_OMP=OFF -DGINKGO_BUILD_MPI=OFF
-- The C compiler identification is GNU 12.2.0
-- The CXX compiler identification is GNU 12.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found hipconfig: /nix/store/xpm66hbbyba0w2y95dnjzncidclnmiy8-hip-amd-5.4.4/bin/hipconfig
-- HIP platform set to amd
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- hip::amdhip64 is SHARED_LIBRARY
-- hip::amdhip64 is SHARED_LIBRARY
CMake Warning at cmake/hip.cmake:173 (find_package):
  By not providing "Findhipfft.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "hipfft", but
  CMake did not find one.

  Could not find a package configuration file provided by "hipfft" with any
  of the following names:

    hipfftConfig.cmake
    hipfft-config.cmake

  Add the installation prefix of "hipfft" to CMAKE_PREFIX_PATH or set
  "hipfft_DIR" to a directory containing one of the above files.  If "hipfft"
  provides a separate development package or SDK, be sure it has been
  installed.
Call Stack (most recent call first):
  CMakeLists.txt:102 (include)


-- hip::amdhip64 is SHARED_LIBRARY
-- hip::amdhip64 is SHARED_LIBRARY
-- hip::amdhip64 is SHARED_LIBRARY
-- Could NOT find ROCTX (missing: ROCTX_LIBRARY ROCTX_INCLUDE_DIR)
-- Performing Test Ginkgo_C_COVERAGE_SUPPORTED
-- Performing Test Ginkgo_C_COVERAGE_SUPPORTED - Success
-- Performing Test Ginkgo_C_TSAN_SUPPORTED
-- Performing Test Ginkgo_C_TSAN_SUPPORTED - Success
-- Performing Test Ginkgo_C_ASAN_SUPPORTED
-- Performing Test Ginkgo_C_ASAN_SUPPORTED - Success
-- Performing Test Ginkgo_C_LSAN_SUPPORTED
-- Performing Test Ginkgo_C_LSAN_SUPPORTED - Success
-- Performing Test Ginkgo_C_UBSAN_SUPPORTED
-- Performing Test Ginkgo_C_UBSAN_SUPPORTED - Success
-- Performing Test Ginkgo_CXX_COVERAGE_SUPPORTED
-- Performing Test Ginkgo_CXX_COVERAGE_SUPPORTED - Success
-- Performing Test Ginkgo_CXX_TSAN_SUPPORTED
-- Performing Test Ginkgo_CXX_TSAN_SUPPORTED - Success
-- Performing Test Ginkgo_CXX_ASAN_SUPPORTED
-- Performing Test Ginkgo_CXX_ASAN_SUPPORTED - Success
-- Performing Test Ginkgo_CXX_LSAN_SUPPORTED
-- Performing Test Ginkgo_CXX_LSAN_SUPPORTED - Success
-- Performing Test Ginkgo_CXX_UBSAN_SUPPORTED
-- Performing Test Ginkgo_CXX_UBSAN_SUPPORTED - Success
-- Performing Test Ginkgo_HIP_COVERAGE_SUPPORTED
-- Performing Test Ginkgo_HIP_COVERAGE_SUPPORTED - Success
-- Performing Test Ginkgo_HIP_TSAN_SUPPORTED
-- Performing Test Ginkgo_HIP_TSAN_SUPPORTED - Success
-- Performing Test Ginkgo_HIP_ASAN_SUPPORTED
-- Performing Test Ginkgo_HIP_ASAN_SUPPORTED - Success
-- Performing Test Ginkgo_HIP_LSAN_SUPPORTED
-- Performing Test Ginkgo_HIP_LSAN_SUPPORTED - Success
-- Performing Test Ginkgo_HIP_UBSAN_SUPPORTED
-- Performing Test Ginkgo_HIP_UBSAN_SUPPORTED - Success
-- Looking for C++ include cxxabi.h
-- Looking for C++ include cxxabi.h - found
-- Could NOT find PAPI (missing: PAPI_LIBRARY PAPI_INCLUDE_DIR)
-- Could NOT find VTune (missing: VTune_EXECUTABLE VTune_LIBRARY VTune_INCLUDE_DIR)
-- Could NOT find METIS (missing: METIS_LIBRARY METIS_INCLUDE_DIR)
-- HWLOC is being forcibly switched off
CMake Error at hip/CMakeLists.txt:91 (hip_add_library):
  Unknown CMake command "hip_add_library".


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
error: builder for '/nix/store/j8yv2k319zqb78h9f072pgglhri0ihzj-ginkgo-hpc-1.6.0.drv' failed with exit code 1;
       last 10 log lines:
       > -- Could NOT find PAPI (missing: PAPI_LIBRARY PAPI_INCLUDE_DIR)
       > -- Could NOT find VTune (missing: VTune_EXECUTABLE VTune_LIBRARY VTune_INCLUDE_DIR)
       > -- Could NOT find METIS (missing: METIS_LIBRARY METIS_INCLUDE_DIR)
       > -- HWLOC is being forcibly switched off
       > CMake Error at hip/CMakeLists.txt:91 (hip_add_library):
       >   Unknown CMake command "hip_add_library".
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/j8yv2k319zqb78h9f072pgglhri0ihzj-ginkgo-hpc-1.6.0.drv'.
```
I keep checking which HIP_PATH is correct, but it doesn't find `hip_add_library`.

I also tried `${pkgs.hip-common}` but no success either.

In Spack we have the structure `hip/lib/cmake/FindHIP.cmake`
while nixpkgs provides  `lib/cmake/hip/FindHIP.cmake` .

I have a feeling that the soft link at `hip/lib/cmake/FindHip.cmake` is missing. Any pointers on how to solve this?

Minor comment. Executing the following provides these results
```
keldu@magni0 /n/s/xpm66hbbyba0w2y95dnjzncidclnmiy8-hip-amd-5.4.4> find . -name "hip-*.cmake" -or -name "*HIP.cmake"
./hip/lib/cmake/hip/hip-config-version.cmake
./hip/lib/cmake/hip/hip-config.cmake
./hip/lib/cmake/hip-lang/hip-lang-config.cmake
./hip/lib/cmake/hip-lang/hip-lang-config-version.cmake
./hip/cmake/FindHIP.cmake
./lib/cmake/hip/hip-targets-release.cmake
./lib/cmake/hip/FindHIP.cmake
./lib/cmake/hip/hip-config-version.cmake
./lib/cmake/hip/hip-config.cmake
./lib/cmake/hip/hip-targets.cmake
./lib/cmake/hip-lang/hip-lang-config.cmake
./lib/cmake/hip-lang/hip-lang-targets-release.cmake
./lib/cmake/hip-lang/hip-lang-targets.cmake
./lib/cmake/hip-lang/hip-lang-config-version.cmake
```
