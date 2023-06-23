From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.torch: enable USE_SYSTEM_LIBS
Date: Fri, 23 Jun 2023 05:09:02 +0000
Message-ID: <239291.patch.15b05e1fdae8@nixpkgs.nixlore.dev>
In-Reply-To: <239291@nixpkgs.nixlore.dev>
References: <239291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291/commits/15b05e1fdae8b585a9b5ee2c57fe804a6537b785
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/google-benchmark/default.nix    |  88 +++++
 .../libraries/pthreadpool/default.nix         |  66 ++++
 .../libraries/science/math/fbgemm/default.nix |  82 +++++
 .../libraries/science/math/fp16/default.nix   |  58 ++++
 .../libraries/science/math/fxdiv/default.nix  |  58 ++++
 .../libraries/science/math/gloo/default.nix   | 122 +++++++
 .../science/math/libtorch/default.nix         | 320 ++++++++++++++++++
 .../libraries/science/math/onnx/default.nix   | 167 +++++++++
 .../science/math/pocketfft/default.nix        |  36 ++
 .../libraries/science/math/psimd/default.nix  |  38 +++
 .../science/math/xnnpack/default.nix          |  69 ++++
 pkgs/development/libraries/sleef/default.nix  | 168 +++++++++
 pkgs/tools/system/cpuinfo/default.nix         |  75 ++++
 pkgs/top-level/all-packages.nix               |  24 ++
 14 files changed, 1371 insertions(+)
 create mode 100644 pkgs/development/libraries/google-benchmark/default.nix
 create mode 100644 pkgs/development/libraries/pthreadpool/default.nix
 create mode 100644 pkgs/development/libraries/science/math/fbgemm/default.nix
 create mode 100644 pkgs/development/libraries/science/math/fp16/default.nix
 create mode 100644 pkgs/development/libraries/science/math/fxdiv/default.nix
 create mode 100644 pkgs/development/libraries/science/math/gloo/default.nix
 create mode 100644 pkgs/development/libraries/science/math/libtorch/default.nix
 create mode 100644 pkgs/development/libraries/science/math/onnx/default.nix
 create mode 100644 pkgs/development/libraries/science/math/pocketfft/default.nix
 create mode 100644 pkgs/development/libraries/science/math/psimd/default.nix
 create mode 100644 pkgs/development/libraries/science/math/xnnpack/default.nix
 create mode 100644 pkgs/development/libraries/sleef/default.nix
 create mode 100644 pkgs/tools/system/cpuinfo/default.nix

diff --git a/pkgs/development/libraries/google-benchmark/default.nix b/pkgs/development/libraries/google-benchmark/default.nix
new file mode 100644
index 000000000000..e5117d4131a2
--- /dev/null
+++ b/pkgs/development/libraries/google-benchmark/default.nix
@@ -0,0 +1,88 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  pkg-config,
+  # buildInputs
+  libpfm,
+  # checkInputs
+  filecheck,
+  gtest,
+  # Configuration options
+  buildSharedLibs ? true,
+  enableLTO ? true,
+  enableLibPFM ? true,
+}: let
+  inherit
+    (lib)
+    lists
+    strings
+    ;
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+  setBuildSharedLibrary = bool:
+    if bool
+    then "shared"
+    else "static";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "benchmark";
+    version = "1.8.0";
+    src = fetchFromGitHub {
+      owner = "google";
+      repo = finalAttrs.pname;
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-pUW9YVaujs/y00/SiPqDgK4wvVsaM7QUp/65k0t7Yr0=";
+    };
+    postPatch = strings.optionalString enableLibPFM ''
+      substituteInPlace test/perf_counters_gtest.cc \
+        --replace \
+          'TEST(PerfCountersTest, NegativeTest) {' \
+          'TEST(PerfCountersTest, NegativeTest) { GTEST_SKIP() << "Skipping single test";'
+    '';
+    nativeBuildInputs = [
+      cmake
+      ninja
+      pkg-config
+    ];
+    buildInputs = lists.optionals enableLibPFM [libpfm];
+    checkInputs = [
+      filecheck
+      gtest
+    ];
+    cmakeFlags =
+      [
+        "-DBENCHMARK_DOWNLOAD_DEPENDENCIES=OFF"
+        # TODO(@connorbaker): Assembly tests require filecheck, which isn't correctly detected, and
+        # fails to compile. Also warns because we're using a version of GCC newer than 5.x.
+        "-DBENCHMARK_ENABLE_ASSEMBLY_TESTS=OFF"
+        "-DBENCHMARK_ENABLE_GTEST_TESTS=${setBool finalAttrs.doCheck}"
+        "-DBENCHMARK_ENABLE_LIBPFM=${setBool enableLibPFM}"
+        "-DBENCHMARK_ENABLE_LTO=${setBool enableLTO}"
+        "-DBENCHMARK_ENABLE_TESTING=${setBool finalAttrs.doCheck}"
+        "-DBENCHMARK_INSTALL_DOCS=ON"
+        "-DBENCHMARK_USE_BUNDLED_GTEST=OFF"
+        # TODO(@connorbaker): Test with clang
+        # "-DBENCHMARK_USE_LIBCXX=OFF"
+        # NOTE: When building static libraries, you may get linker errors due to private symbols!
+        "-DBUILD_SHARED_LIBS=${setBuildSharedLibrary buildSharedLibs}"
+      ]
+      ++ lists.optionals finalAttrs.doCheck [
+        "-DLLVM_FILECHECK_EXE=${lib.getExe filecheck}"
+      ];
+    doCheck = true;
+    enableParallelChecking = false;
+    meta = with lib; {
+      description = "A microbenchmark support library";
+      homepage = "https://github.com/google/benchmark";
+      license = licenses.asl20;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/development/libraries/pthreadpool/default.nix b/pkgs/development/libraries/pthreadpool/default.nix
new file mode 100644
index 000000000000..dad36627e9fe
--- /dev/null
+++ b/pkgs/development/libraries/pthreadpool/default.nix
@@ -0,0 +1,66 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  # buildInputs
+  fxdiv,
+  # checkInputs
+  gbenchmark,
+  gtest,
+  # Configuration options
+  buildSharedLibs ? true,
+}: let
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+  setBuildSharedLibrary = bool:
+    if bool
+    then "shared"
+    else "static";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "pthreadpool";
+    version = finalAttrs.src.rev;
+    src = fetchFromGitHub {
+      owner = "Maratyszcza";
+      repo = finalAttrs.pname;
+      rev = "edeb5d6b967bef092ff195ab40e216fa5ac11f61";
+      hash = "sha256-A5wPra4hkalizEHh/Rgga8itI4V1N7ZzascQ68ntXn4=";
+    };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/Maratyszcza/pthreadpool/pull/27.patch";
+        hash = "sha256-ouGnLqRcep2ZsrWepRHafE1sRc7j8b9DTsUqObStIS4=";
+      })
+    ];
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+    buildInputs = [fxdiv];
+    cmakeFlags = [
+      "-DBUILD_SHARED_LIBS:STRING=${setBuildSharedLibrary buildSharedLibs}"
+      "-DPTHREADPOOL_ALLOW_DEPRECATED_API:BOOL=ON"
+      "-DPTHREADPOOL_BUILD_BENCHMARKS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DPTHREADPOOL_BUILD_TESTS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DUSE_SYSTEM_LIBS:BOOL=ON"
+    ];
+    doCheck = true;
+    checkInputs = [
+      gbenchmark
+      gtest
+    ];
+    meta = with lib; {
+      description = "Portable (POSIX/Windows/Emscripten) thread pool for C/C++";
+      homepage = "https://github.com/Maratyszcza/pthreadpool";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/development/libraries/science/math/fbgemm/default.nix b/pkgs/development/libraries/science/math/fbgemm/default.nix
new file mode 100644
index 000000000000..d7c1a2879858
--- /dev/null
+++ b/pkgs/development/libraries/science/math/fbgemm/default.nix
@@ -0,0 +1,82 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  blas,
+  cmake,
+  ninja,
+  python3,
+  # buildInputs
+  asmjit,
+  cpuinfo,
+  # checkInputs
+  gbenchmark,
+  gtest,
+  # Configuration options
+  buildSharedLibs ? true,
+}: let
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+  setBuildSharedLibrary = bool:
+    if bool
+    then "shared"
+    else "static";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "FBGEMM";
+    version = finalAttrs.src.rev;
+    src = fetchFromGitHub {
+      owner = "pytorch";
+      repo = finalAttrs.pname;
+      rev = "eea011607fed1b8f2527dca3385fed94001d4227";
+      fetchSubmodules = true;
+      hash = "sha256-PiMd+3EDKRJ/RrU3B9yduEK+lbVt2k2miRMx+ys+PSc=";
+    };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/pytorch/FBGEMM/pull/1859.patch";
+        hash = "sha256-htt1oDTLet1t9QUUcChf7pbC+WgMwnvMDB4xaWjh/D0=";
+      })
+    ];
+    nativeBuildInputs = [
+      cmake
+      ninja
+      python3
+    ];
+    buildInputs = [
+      blas
+      asmjit
+      cpuinfo
+    ];
+    # NOTE: GPU-enabled FBGEMM has a dependency on libtorch. Unfortunately,
+    # libtorch itself depends on FBGEMM. I (@connorbaker) don't know how to cleanly
+    # resolve this circular dependency, so I'm just going to disable GPU support.
+    # NOTE: There's no real USE_CUDA flag. FBGEMM uses USE_ROCM to determine if
+    # it should use CUDA or ROCm.
+    cmakeFlags = [
+      "-DUSE_SYSTEM_LIBS:BOOL=ON"
+      "-DFBGEMM_BUILD_BENCHMARKS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DFBGEMM_BUILD_FBGEMM_GPU:BOOL=OFF"
+      "-DFBGEMM_BUILD_TESTS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DFBGEMM_LIBRARY_TYPE:STRING=${setBuildSharedLibrary buildSharedLibs}"
+    ];
+    # To avoid installing the benchmarks and test libraries, set doCheck to false.
+    doCheck = true;
+    checkInputs = [
+      gbenchmark
+      gtest
+    ];
+    passthru = {inherit blas;};
+    meta = with lib; {
+      description = "Low-precision, high-performance matrix-matrix multiplications and convolution library for server-side inference";
+      homepage = "https://github.com/pytorch/FBGEMM";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/development/libraries/science/math/fp16/default.nix b/pkgs/development/libraries/science/math/fp16/default.nix
new file mode 100644
index 000000000000..e83136766a4f
--- /dev/null
+++ b/pkgs/development/libraries/science/math/fp16/default.nix
@@ -0,0 +1,58 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  # buildInputs
+  psimd,
+  # checkInputs
+  gbenchmark,
+  gtest,
+}: let
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "FP16";
+    version = finalAttrs.src.rev;
+    src = fetchFromGitHub {
+      owner = "Maratyszcza";
+      repo = finalAttrs.pname;
+      rev = "0a92994d729ff76a58f692d3028ca1b64b145d91";
+      hash = "sha256-m2d9bqZoGWzuUPGkd29MsrdscnJRtuIkLIMp3fMmtRY=";
+    };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/Maratyszcza/FP16/pull/23.patch";
+        hash = "sha256-a2K4IYyjae29HTUHd86THCzdJhxHFieTGYayw/Ge/GM=";
+      })
+    ];
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+    buildInputs = [psimd];
+    cmakeFlags = [
+      "-DFP16_BUILD_BENCHMARKS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DFP16_BUILD_TESTS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DUSE_SYSTEM_LIBS:BOOL=ON"
+    ];
+    doCheck = true;
+    checkInputs = [
+      gbenchmark
+      gtest
+    ];
+    meta = with lib; {
+      description = "Header-only library for conversion to/from half-precision floating point formats";
+      homepage = "https://github.com/Maratyszcza/FP16";
+      license = licenses.mit;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/development/libraries/science/math/fxdiv/default.nix b/pkgs/development/libraries/science/math/fxdiv/default.nix
new file mode 100644
index 000000000000..3ec6e126192d
--- /dev/null
+++ b/pkgs/development/libraries/science/math/fxdiv/default.nix
@@ -0,0 +1,58 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  # checkInputs
+  gbenchmark,
+  gtest,
+  # Configuration options
+  useInlineAssembly ? false,
+}: let
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "FXdiv";
+    version = finalAttrs.src.rev;
+    src = fetchFromGitHub {
+      owner = "Maratyszcza";
+      repo = finalAttrs.pname;
+      rev = "63058eff77e11aa15bf531df5dd34395ec3017c8";
+      hash = "sha256-LjX5kivfHbqCIA5pF9qUvswG1gjOFo3CMpX0VR+Cn38=";
+    };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/Maratyszcza/FXdiv/pull/5.patch";
+        hash = "sha256-yKY1iSd1AWm7eHeRX+KvEqq6qrHDPdELOoHTbOr2BI0=";
+      })
+    ];
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+    cmakeFlags = [
+      "-DUSE_SYSTEM_LIBS:BOOL=ON"
+      "-DFXDIV_BUILD_BENCHMARKS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DFXDIV_BUILD_TESTS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DFXDIV_USE_INLINE_ASSEMBLY:BOOL=${setBool useInlineAssembly}"
+    ];
+    doCheck = true;
+    checkInputs = [
+      gbenchmark
+      gtest
+    ];
+    meta = with lib; {
+      description = "Header-only library for division via fixed-point multiplication by inverse";
+      homepage = "https://github.com/Maratyszcza/FXdiv";
+      license = licenses.mit;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/development/libraries/science/math/gloo/default.nix b/pkgs/development/libraries/science/math/gloo/default.nix
new file mode 100644
index 000000000000..a5a8fbc20679
--- /dev/null
+++ b/pkgs/development/libraries/science/math/gloo/default.nix
@@ -0,0 +1,122 @@
+{
+  config,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  pkg-config, # to find libuv
+  # buildInputs
+  cudaPackages, # for cuda
+  openssl,
+  pkgsStatic, # for libuv
+  # checkInputs
+  gtest,
+  # Configuration options
+  buildSharedLibs ? true,
+  useCuda ? config.cudaSupport or false,
+  useLibUv ? true,
+}: let
+  inherit (lib) lists strings;
+  inherit
+    (cudaPackages)
+    autoAddOpenGLRunpathHook
+    backendStdenv
+    cuda_cudart
+    cuda_nvcc
+    cudaFlags
+    nccl
+    ;
+  cudaArchitectures = builtins.map cudaFlags.dropDot cudaFlags.cudaCapabilities;
+  cudaArchitecturesString = strings.concatStringsSep " " cudaArchitectures;
+
+  setBuildSharedLibrary = bool:
+    if bool
+    then "shared"
+    else "static";
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "gloo";
+    version = finalAttrs.src.rev;
+    src = fetchFromGitHub {
+      owner = "facebookincubator";
+      repo = finalAttrs.pname;
+      rev = "c6f3a5bcf568dafc9a8ae482e8cc900633dd6db1";
+      hash = "sha256-4Ny0Dnd1NTGPHAAyHJeY5HtZIYcNkdu+T3G7ZaQ6uMY=";
+    };
+    nativeBuildInputs =
+      [
+        cmake
+        ninja
+        pkg-config
+      ]
+      ++ lists.optionals useCuda [autoAddOpenGLRunpathHook];
+    buildInputs =
+      [openssl]
+      # Requires static libuv for some reason
+      ++ lists.optionals useLibUv [pkgsStatic.libuv]
+      ++ lists.optionals useCuda [
+        cuda_cudart
+        cuda_nvcc # crt/host_config.h
+        nccl
+      ];
+
+    postPatch =
+      # Gloo won't build with OpenSSL != 1.1 at the moment. See
+      # https://github.com/facebookincubator/gloo/issues/358 for more.
+      ''
+        substituteInPlace gloo/CMakeLists.txt \
+          --replace \
+            'find_package(OpenSSL 1.1 REQUIRED EXACT)' \
+            'find_package(OpenSSL REQUIRED)'
+        substituteInPlace gloo/test/CMakeLists.txt \
+          --replace \
+            'find_package(OpenSSL 1.1 REQUIRED EXACT)' \
+            'find_package(OpenSSL REQUIRED)'
+      ''
+      # Gloo doesn't allow us to manually specify exactly what architectures to build for,
+      # so we do a bit of hack and change the list of known architectures to the one we want.
+      + strings.optionalString useCuda ''
+        substituteInPlace cmake/Cuda.cmake \
+          --replace \
+            'set(gloo_known_gpu_archs ' \
+            'set(gloo_known_gpu_archs "${cudaArchitecturesString}") #'
+      '';
+
+    cmakeFlags =
+      [
+        "-DBUILD_BENCHMARK:BOOL=OFF" # Produces binaries in out
+        "-DBUILD_SHARED_LIBS:STRING=${setBuildSharedLibrary buildSharedLibs}"
+        "-DBUILD_TEST:BOOL=${setBool finalAttrs.doCheck}"
+        "-DGLOO_USE_CUDA_TOOLKIT:BOOL=OFF" # We use redistributables, not the toolkit
+        "-DUSE_CUDA:BOOL=${setBool useCuda}"
+        "-DUSE_IBVERBS:BOOL=OFF"
+        "-DUSE_LIBUV:BOOL=${setBool useLibUv}"
+        "-DUSE_NCCL:BOOL=${setBool useCuda}"
+        "-DUSE_RCCL:BOOL=OFF"
+        "-DUSE_REDIS:BOOL=OFF"
+        "-DUSE_TCP_OPENSSL_LINK:BOOL=OFF"
+        "-DUSE_TCP_OPENSSL_LOAD:BOOL=ON" # default for PyTorch
+      ]
+      ++ lists.optionals useCuda [
+        "-DCMAKE_C_COMPILER:FILEPATH=${backendStdenv.cc}/bin/cc"
+        "-DCMAKE_CXX_COMPILER:FILEPATH=${backendStdenv.cc}/bin/c++"
+      ];
+
+    doCheck = false;
+    checkInputs = [gtest];
+
+    meta = with lib; {
+      description = "Collective communications library with various primitives for multi-machine training";
+      homepage = "https://github.com/facebookincubator/gloo";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/development/libraries/science/math/libtorch/default.nix b/pkgs/development/libraries/science/math/libtorch/default.nix
new file mode 100644
index 000000000000..fe143ef73494
--- /dev/null
+++ b/pkgs/development/libraries/science/math/libtorch/default.nix
@@ -0,0 +1,320 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  pkgs,
+  symlinkJoin,
+  # nativeBuildInputs
+  asmjit,
+  blas,
+  cmake,
+  config,
+  cpuinfo,
+  cudaPackages ? {},
+  fbgemm,
+  flatbuffers,
+  fmt,
+  fp16,
+  fxdiv,
+  gflags,
+  glog,
+  gloo,
+  lib,
+  magma,
+  mpi,
+  ninja,
+  numactl,
+  protobuf,
+  psimd,
+  pthreadpool,
+  python3,
+  python3Packages,
+  stdenv,
+  zlib,
+  zstd,
+  # configuration flags
+  useCuda ? config.cudaSupport or false,
+  useCudnn ? useCuda,
+  useGloo ? true,
+  useMagma ? (useCuda || useRocm),
+  useMkldnn ? true,
+  useMpi ? false,
+  useNuma ? true,
+  useRocm ? false,
+  useXnnpack ? true,
+  useZstd ? true,
+}: let
+  inherit (lib) lists;
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+
+  # TODO(@connorbaker): Patches are incompatible with current version
+  sleef = pkgs.sleef.overrideAttrs (oldAttrs: {
+    patches = [];
+    src = oldAttrs.src.override {
+      rev = "e0a003ee838b75d11763aa9c3ef17bf71a725bff";
+      hash = "sha256-0atbkbLqyMVdZDZiSvGNp7vgZ6/dAQz9BL4Wu2kURlY=";
+    };
+  });
+
+  # TODO(@connorbaker): Our copy of oneDNN is too new -- PyTorch requires 2.7.x currently.
+  # You can see what they're using by checking the third_party/ideep submodule.
+  oneDNN = pkgs.oneDNN.overrideAttrs (oldAttrs: let
+    version = "2.7.4";
+  in {
+    inherit version;
+    src = oldAttrs.src.override {
+      rev = "v${version}";
+      # NOTE: The original derivation uses sha256, so we must override that instead of specifying
+      # hash. If we specify hash, it will be ignored.
+      sha256 = "sha256-wpkZjHy4gDQXbVFAkJLt14D6Y/eEy8mhvjgswX62ABI=";
+    };
+  });
+
+  # TODO(@connorbaker): API-breaking changes introduced recently in things like
+  # - https://github.com/google/XNNPACK/pull/4903
+  # - https://github.com/google/XNNPACK/pull/4646
+  xnnpack = pkgs.xnnpack.overrideAttrs (oldAttrs: {
+    src = oldAttrs.src.override {
+      rev = "db68602a37353f3050c1835d5609a1ce1a3f3d2a";
+      hash = "sha256-h/dRbFY2BIx/99mZ3MbQY0VdeystLNSDSd9tEfXTV9s=";
+    };
+  });
+
+  cuda-redist = symlinkJoin {
+    name = "cuda-redist";
+    paths = with cudaPackages;
+      [
+        autoAddOpenGLRunpathHook
+        cuda_cccl # <thrust> and CUB
+        cuda_cudart
+        cuda_cupti # Needed by Kineto for GPU profiling
+        cuda_nvcc
+        cuda_nvml_dev
+        cuda_nvrtc
+        cuda_nvtx
+        libcublas
+        libcufft
+        libcurand
+        libcusolver
+        libcusparse
+        nccl.dev
+      ]
+      ++ lists.optionals useCudnn [cudnn];
+  };
+
+  mkDerivation =
+    if useCuda
+    then cudaPackages.backendStdenv.mkDerivation
+    else stdenv.mkDerivation;
+in
+  mkDerivation (finalAttrs: {
+    pname = "libtorch";
+    version = "2.0.2";
+    src = fetchFromGitHub {
+      owner = "pytorch";
+      repo = "pytorch";
+      rev = "0c8323e4a403500ca2ff18910fee8b27c27926e7";
+      fetchSubmodules = true;
+      hash = "sha256-Da3Nv4+GRnZoDWO7/KNUaxfD71o/Rw86xyxYY9yAxXg=";
+    };
+    patches = [
+      # USE_SYSTEM_*
+      (fetchpatch {
+        url = "https://github.com/pytorch/pytorch/pull/104576.patch";
+        hash = "sha256-7ySVkJlsNrP1GI887XetMBB+Xf5RYFcHiMArsoEvCxI=";
+      })
+      # Allow newer CUDA capabilities via cpp_extension
+      (fetchpatch {
+        url = "https://github.com/pytorch/pytorch/pull/104615.patch";
+        hash = "sha256-V3SPFKVs4ggrKMysovof3ZXiHCUbgm/u2RyDs3VtZC0=";
+      })
+    ];
+
+    preConfigure =
+      # Enter third_party directory
+      ''
+        pushd third_party
+      ''
+      # Remove libraries which are unmaintained or haven't been updated in a long time.
+      # - gemmlowp: Dependency of QNNPACK
+      # - NNPACK: Superceded by XNNPACK
+      # - neon2sse: Dependency of QNNPACK
+      # - python-enum: Unused
+      # - python-peachpy: NNPACK dependency
+      # - python-six: Unused
+      # - QNNPACK: Unmaintained, functionality reproduced by PyTorch QNNPACK
+      # - tbb: TBB support is deprecated
+      # - tensorpipe: Unmaintained
+      + ''
+        rm -rf gemmlowp*
+        rm -rf neon2sse*
+        rm -rf NNPACK*
+        rm -rf python-enum*
+        rm -rf python-peachpy*
+        rm -rf python-six*
+        rm -rf QNNPACK*
+        rm -rf tbb*
+        rm -rf tensorpipe*
+      ''
+      # Remove libraries we've migrated to Nixpkgs
+      # NOTE: Cannot remove third_party/ideep* because it is used in the build.
+      # However, we can remove third_party/ideep/mkl-dnn.
+      + ''
+        rm -rf cpuinfo*
+        rm -rf cub*
+        rm -rf fbgemm*
+        rm -rf flatbuffers*
+        rm -rf fmt*
+        rm -rf FP16*
+        rm -rf FXdiv*
+        rm -rf gloo*
+        rm -rf ideep/mkl-dnn*
+        rm -rf protobuf*
+        rm -rf psimd*
+        rm -rf pthreadpool*
+        rm -rf pybind11*
+        rm -rf sleef*
+        rm -rf xnnpack* XNNPACK*
+        rm -rf zstd*
+      ''
+      # Patch kineto to use our copy of fmt to avoid conflicts caused by it trying to create a
+      # library of the same name.
+      + ''
+        pushd kineto/libkineto
+        rm -rf third_party/fmt
+        substituteInPlace CMakeLists.txt \
+          --replace \
+            'if(NOT TARGET fmt)' \
+            "$(printf 'find_package(fmt REQUIRED)\nif(FALSE)')" \
+          --replace \
+            '$<BUILD_INTERFACE:''${FMT_INCLUDE_DIR}>' \
+            ""
+        popd
+      ''
+      # Return to root directory
+      + ''
+        popd
+      ''
+      # Fix CUDA detection (while keeping FindCUDNN) by forcing use of upstream CMake.
+      # TODO(@connorbaker): Install fails because it expects cmake/Modules/FindCUDAToolkit to exist.
+      # + ''
+      #   rm cmake/Modules/FindCUDAToolkit.cmake
+      #   rm -rf cmake/Modules_CUDA_fix/{upstream,FindCUDA.cmake}
+      # ''
+      # TODO(@connorbaker): The NCCL version check never seems to work (blank version).
+      + ''
+        substituteInPlace cmake/Modules/FindNCCL.cmake \
+          --replace \
+            'if (NCCL_VERSION_DEFINED)' \
+            'if (FALSE)'
+      '';
+
+    # TODO(@connorbaker): Use DISABLE_NNPACK_AND_FAMILY for CUDA builds. Allows us to drop
+    # dependencies on pytorch_qnnpack, xnnpack, and pthreadpool.
+
+    # TODO(@connorbaker): Looks like PyTorch disables use of CMAKE_CUDA_ARCHITECTURES?
+    # https://github.com/pytorch/pytorch/blob/ea4d5c45385233af6be36aa50a6945ee9c704b74/cmake/public/cuda.cmake#L328-L329
+
+    nativeBuildInputs =
+      # Build system
+      [
+        cmake
+        ninja
+      ]
+      # Core dependencies
+      ++ [
+        asmjit
+        blas.provider
+        cpuinfo
+        fbgemm
+        flatbuffers
+        fmt
+        fp16
+        fxdiv
+        gflags
+        glog
+        protobuf
+        psimd
+        pthreadpool
+        python3
+        python3Packages.numpy
+        python3Packages.pybind11
+        python3Packages.pyyaml
+        python3Packages.setuptools
+        python3Packages.typing-extensions
+        sleef
+        zlib
+      ]
+      # Optional dependencies
+      ++ lists.optionals useCuda [cuda-redist]
+      ++ lists.optionals useGloo [gloo]
+      ++ lists.optionals useMagma [magma]
+      ++ lists.optionals useMkldnn [oneDNN.dev] # oneDNN is the new name for MKL-DNN
+      ++ lists.optionals useMpi [mpi]
+      ++ lists.optionals useNuma [numactl]
+      ++ lists.optionals useXnnpack [xnnpack]
+      ++ lists.optionals useZstd [zstd.dev];
+
+    cmakeFlags =
+      # Core configuration options
+      [
+        "-DATEN_NO_TEST:BOOL=ON"
+        "-DBUILD_PYTHON:BOOL=OFF"
+        "-DBUILD_SHARED_LIBS:BOOL=ON"
+        "-DCMAKE_BUILD_TYPE:STRING=Release"
+        "-DUSE_PRECOMPILED_HEADERS:BOOL=ON"
+      ]
+      # Core dependencies
+      ++ [
+        "-DUSE_GLOG:BOOL=ON"
+        "-DUSE_GFLAGS:BOOL=ON"
+        "-DUSE_SYSTEM_PROTOBUF:BOOL=ON"
+        "-DUSE_FBGEMM:BOOL=ON" # TODO(@connorbaker): This is only for x86 builds?
+        "-DUSE_PYTORCH_QNNPACK:BOOL=ON" # In-tree and maintained, unlike QNNPACK
+        "-DUSE_SYSTEM_CPUINFO:BOOL=ON"
+        "-DUSE_SYSTEM_FBGEMM:BOOL=ON"
+        "-DUSE_SYSTEM_FLATBUFFERS:BOOL=ON"
+        "-DUSE_SYSTEM_FMT:BOOL=ON"
+        "-DUSE_SYSTEM_FP16:BOOL=ON"
+        "-DUSE_SYSTEM_FXDIV:BOOL=ON"
+        "-DUSE_SYSTEM_PSIMD:BOOL=ON"
+        "-DUSE_SYSTEM_PTHREADPOOL:BOOL=ON"
+        "-DUSE_SYSTEM_PYBIND11:BOOL=ON"
+        "-DUSE_SYSTEM_SLEEF:BOOL=ON"
+      ]
+      # Libraries which should no longer be used because they are not maintained.
+      # - NNPACK: https://github.com/Maratyszcza/NNPACK/issues/168#issuecomment-553529745
+      # - QNNPACK: https://github.com/pytorch/QNNPACK
+      # - TensorPipe: https://github.com/pytorch/tensorpipe
+      ++ [
+        "-DUSE_NNPACK:BOOL=OFF"
+        "-DUSE_QNNPACK:BOOL=OFF"
+        "-DUSE_TENSORPIPE:BOOL=OFF"
+      ]
+      # Optional features
+      ++ [
+        "-DUSE_CUDA:BOOL=${setBool useCuda}"
+        "-DUSE_CUDNN:BOOL=${setBool useCudnn}"
+        "-DUSE_GLOO:BOOL=${setBool useGloo}"
+        "-DUSE_MAGMA:BOOL=${setBool useMagma}"
+        "-DUSE_MKLDNN:BOOL=${setBool useMkldnn}"
+        "-DUSE_MPI:BOOL=${setBool useMpi}"
+        "-DUSE_NCCL:BOOL=${setBool useCuda}"
+        "-DUSE_NUMA:BOOL=${setBool useNuma}"
+        "-DUSE_STATIC_NCCL:BOOL=${setBool useCuda}"
+        "-DUSE_SYSTEM_GLOO:BOOL=${setBool useGloo}"
+        "-DUSE_SYSTEM_NCCL:BOOL=${setBool useCuda}"
+        "-DUSE_SYSTEM_MKLDNN:BOOL=${setBool useMkldnn}"
+        "-DUSE_SYSTEM_XNNPACK:BOOL=${setBool useXnnpack}"
+        "-DUSE_SYSTEM_ZSTD:BOOL=${setBool useZstd}"
+        "-DUSE_XNNPACK:BOOL=${setBool useXnnpack}"
+        "-DUSE_ZSTD:BOOL=${setBool useZstd}"
+      ]
+      # Special handling for CUDA
+      # TODO(@connorbaker): Generalize to support requested capabilities.
+      ++ lists.optionals useCuda [
+        "-DTORCH_CUDA_ARCH_LIST:STRING=8.9"
+      ];
+  })
diff --git a/pkgs/development/libraries/science/math/onnx/default.nix b/pkgs/development/libraries/science/math/onnx/default.nix
new file mode 100644
index 000000000000..74faf224290b
--- /dev/null
+++ b/pkgs/development/libraries/science/math/onnx/default.nix
@@ -0,0 +1,167 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  pkg-config,
+  python3,
+  protobuf,
+  # Sources required to build
+  cpuinfo,
+  fp16,
+  fxdiv,
+  psimd,
+  pthreadpool,
+  python3Packages,
+  # Sources required to test
+  gtest,
+  # Configuration options
+  buildSharedLibs ? true,
+}: let
+  gtestStatic = gtest.override {static = true;};
+  setBuildSharedLibrary = bool:
+    if bool
+    then "shared"
+    else "static";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "onnx";
+    version = "1.14.0";
+
+    src = fetchFromGitHub {
+      owner = finalAttrs.pname;
+      repo = finalAttrs.pname;
+      rev = "refs/tags/v${finalAttrs.version}";
+      hash = "sha256-f+s25Y/jGosaSdoZY6PE3j6pENkfDcD+IQndrbtuzWg=";
+    };
+
+    doCheck = true;
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+      pkg-config
+      python3
+      protobuf
+      # pybind11
+    ];
+
+    # propagatedBuildInputs = [
+    #   protobuf
+    #   numpy
+    #   typing-extensions
+    # ];
+
+    # nativeCheckInputs = [
+    #   nbval
+    #   parameterized
+    #   pytestCheckHook
+    #   tabulate
+    # ];
+
+    postPatch = ''
+      chmod +x tools/protoc-gen-mypy.sh.in
+      patchShebangs tools/protoc-gen-mypy.sh.in
+
+      substituteInPlace setup.py \
+        --replace 'setup_requires.append("pytest-runner")' ""
+
+      # prevent from fetching & building own gtest
+      substituteInPlace CMakeLists.txt \
+        --replace 'include(googletest)' ""
+      substituteInPlace cmake/unittest.cmake \
+        --replace 'googletest)' ')'
+    '';
+
+    cmakeFlags = [
+      "-DBUILD_SHARED_LIBS=${setBuildSharedLibrary buildSharedLibs}"
+      "-DCMAKE_INSTALL_LIBDIR=lib"
+      "-DONNX_USE_PROTOBUF_SHARED_LIBS=ON"
+      "-DONNX_BUILD_TESTS=ON"
+      "-Dgoogletest_STATIC_LIBRARIES=${gtestStatic}/lib/libgtest.a"
+      "-Dgoogletest_INCLUDE_DIRS=${lib.getDev gtestStatic}/include"
+    ];
+
+    # preConfigure = ''
+    #   # Set CMAKE_INSTALL_LIBDIR to lib explicitly, because otherwise it gets set
+    #   # to lib64 and cmake incorrectly looks for the protobuf library in lib64
+    #   export CMAKE_ARGS="-DCMAKE_INSTALL_LIBDIR=lib -DONNX_USE_PROTOBUF_SHARED_LIBS=ON"
+    #   export CMAKE_ARGS+=" -Dgoogletest_STATIC_LIBRARIES=${gtestStatic}/lib/libgtest.a -Dgoogletest_INCLUDE_DIRS=${lib.getDev gtestStatic}/include"
+    #   export ONNX_BUILD_TESTS=1
+    # '';
+
+    # preBuild = ''
+    #   export MAX_JOBS=$NIX_BUILD_CORES
+    # '';
+
+    # The executables are just utility scripts that aren't too important
+    # postInstall = ''
+    #   rm -r $out/bin
+    # '';
+
+    # The setup.py does all the configuration
+    # dontUseCmakeConfigure = true;
+
+    # preCheck = ''
+    #   export HOME=$(mktemp -d)
+
+    #   # detecting source dir as a python package confuses pytest
+    #   mv onnx/__init__.py onnx/__init__.py.hidden
+    # '';
+
+    # pytestFlagsArray = [
+    #   "onnx/test"
+    #   "onnx/examples"
+    # ];
+
+    # disabledTests =
+    #   [
+    #     # attempts to fetch data from web
+    #     "test_bvlc_alexnet_cpu"
+    #     "test_densenet121_cpu"
+    #     "test_inception_v1_cpu"
+    #     "test_inception_v2_cpu"
+    #     "test_resnet50_cpu"
+    #     "test_shufflenet_cpu"
+    #     "test_squeezenet_cpu"
+    #     "test_vgg19_cpu"
+    #     "test_zfnet512_cpu"
+    #   ]
+    #   ++ lib.optionals stdenv.isAarch64 [
+    #     # AssertionError: Output 0 of test 0 in folder
+    #     "test__pytorch_converted_Conv2d_depthwise_padded"
+    #     "test__pytorch_converted_Conv2d_dilated"
+    #     "test_dft"
+    #     "test_dft_axis"
+    #     # AssertionError: Mismatch in test 'test_Conv2d_depthwise_padded'
+    #     "test_xor_bcast4v4d"
+    #     # AssertionError: assert 1 == 0
+    #     "test_ops_tested"
+    #   ];
+
+    # disabledTestPaths = [
+    #   # Unexpected output fields from running code: {'stderr'}
+    #   "onnx/examples/np_array_tensorproto.ipynb"
+    # ];
+
+    __darwinAllowLocalNetworking = true;
+
+    # postCheck = ''
+    #   # run "cpp" tests
+    #   .setuptools-cmake-build/onnx_gtests
+    # '';
+
+    # pythonImportsCheck = [
+    #   "onnx"
+    # ];
+
+    meta = with lib; {
+      description = "Open Neural Network Exchange";
+      homepage = "https://onnx.ai";
+      license = licenses.asl20;
+      maintainers = with maintainers; [acairncross];
+    };
+  })
diff --git a/pkgs/development/libraries/science/math/pocketfft/default.nix b/pkgs/development/libraries/science/math/pocketfft/default.nix
new file mode 100644
index 000000000000..6bb2ef47030a
--- /dev/null
+++ b/pkgs/development/libraries/science/math/pocketfft/default.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  pname = "pocketfft";
+  version = finalAttrs.src.rev;
+  src = fetchFromGitHub {
+    owner = "mreineck";
+    repo = finalAttrs.pname;
+    rev = "076cb3d2536b7c5d0629093ad886e10ac05f3623";
+    hash = "sha256-9j26WipCJyWj2Z5YTEB3xTbwLlN4FnBzZUcM/WIppYk=";
+  };
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = true;
+  preCheck = ''
+    c++ -std=c++11 -O2 -o pocketfft_demo pocketfft_demo.cc
+    echo "Running pocketfft_demo"
+    ./pocketfft_demo > /dev/null
+    echo "Success!"
+  '';
+  preInstall = ''
+    mkdir -p "$out/include"
+    cp "$src/pocketfft_hdronly.h" "$out/include/pocketfft_hdronly.h"
+  '';
+  meta = with lib; {
+    description = "Heavily modified implementation of FFTPack";
+    homepage = "https://github.com/mreineck/pocketfft";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [connorbaker];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/science/math/psimd/default.nix b/pkgs/development/libraries/science/math/psimd/default.nix
new file mode 100644
index 000000000000..780d7c0f325a
--- /dev/null
+++ b/pkgs/development/libraries/science/math/psimd/default.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  pname = "psimd";
+  version = finalAttrs.src.rev;
+  src = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = finalAttrs.pname;
+    rev = "072586a71b55b7f8c584153d223e95687148a900";
+    hash = "sha256-lV+VZi2b4SQlRYrhKx9Dxc6HlDEFz3newvcBjTekupo=";
+  };
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Maratyszcza/psimd/pull/5.patch";
+      hash = "sha256-fw9+Z//Qv5pX6aly3HacRnhjNBsuIGUsA2OYmqV7yrk=";
+    })
+  ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  doCheck = true;
+  meta = with lib; {
+    description = "Portable 128-bit SIMD intrinsics";
+    homepage = "https://github.com/Maratyszcza/psimd";
+    license = licenses.mit;
+    maintainers = with maintainers; [connorbaker];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/science/math/xnnpack/default.nix b/pkgs/development/libraries/science/math/xnnpack/default.nix
new file mode 100644
index 000000000000..36f2bec43b0b
--- /dev/null
+++ b/pkgs/development/libraries/science/math/xnnpack/default.nix
@@ -0,0 +1,69 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  # buildInputs
+  cpuinfo,
+  fp16,
+  fxdiv,
+  libpfm,
+  pthreadpool,
+  # Configuration options
+  buildSharedLibs ? true,
+}: let
+  setBuildSharedLibrary = bool:
+    if bool
+    then "shared"
+    else "static";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "XNNPACK";
+    version = finalAttrs.src.rev;
+    src = fetchFromGitHub {
+      owner = "google";
+      repo = finalAttrs.pname;
+      rev = "bc76fa1cd86ad73064241a257113a84e14bda1fe";
+      hash = "sha256-GHFi+v2rORu61V2d2oYQvAFXzrzeXOSnKjRRNvoo4bY=";
+    };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/google/XNNPACK/pull/5031.patch";
+        hash = "sha256-6cJ5bi59G5XfTDdCy83bLPlm3LMAK7Mg6eyk3QMAt5A=";
+      })
+    ];
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+    buildInputs = [
+      cpuinfo
+      fp16
+      fxdiv
+      libpfm
+      pthreadpool
+    ];
+    # NOTE: USE_SYSTEM_LIBS doesn't seem to be compatible with BUILD_BECHMARKS or BUILD_TESTS.
+    # For this reason, doCheck is false.
+    # https://github.com/google/XNNPACK/issues/1543
+    # See Debain CMake arguments here: https://salsa.debian.org/deeplearning-team/xnnpack/-/blob/master/debian/rules#L8-12
+    cmakeFlags = [
+      "-DXNNPACK_BUILD_BENCHMARKS:BOOL=OFF"
+      "-DXNNPACK_BUILD_TESTS:BOOL=OFF"
+      "-DXNNPACK_ENABLE_DWCONV_MULTIPASS:BOOL=ON"
+      "-DXNNPACK_LIBRARY_TYPE:STRING=${setBuildSharedLibrary buildSharedLibs}"
+      "-DXNNPACK_USE_SYSTEM_LIBS:BOOL=ON"
+    ];
+    doCheck = false;
+    meta = with lib; {
+      description = "High-efficiency floating-point neural network inference operators for mobile, server, and Web";
+      homepage = "https://github.com/google/XNNPACK";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/development/libraries/sleef/default.nix b/pkgs/development/libraries/sleef/default.nix
new file mode 100644
index 000000000000..9fcbb0cfe416
--- /dev/null
+++ b/pkgs/development/libraries/sleef/default.nix
@@ -0,0 +1,168 @@
+{
+  config,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  cudaPackages ? {},
+  ninja,
+  # checkInputs
+  fftw,
+  gmp,
+  mpfr,
+  openssl,
+  # Configuration options
+  buildSharedLibs ? true,
+  enableCuda ? config.cudaSupport or false,
+}: let
+  inherit
+    (lib)
+    lists
+    strings
+    ;
+  inherit
+    (cudaPackages)
+    autoAddOpenGLRunpathHook
+    backendStdenv
+    cuda_cudart
+    cuda_nvcc
+    cudaFlags
+    ;
+  cudaArchitectures = builtins.map cudaFlags.dropDot cudaFlags.cudaCapabilities;
+  cudaArchitecturesString = strings.concatStringsSep ";" cudaArchitectures;
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "sleef";
+    # NOTE: Sleef has fallen into disrepair (https://github.com/shibatch/sleef/issues/442) so we
+    # use a newer commit and several patches.
+    version = "3.6.0";
+    src = fetchFromGitHub {
+      owner = "shibatch";
+      repo = finalAttrs.pname;
+      rev = "85440a5e87dae36ca1b891de14bc83b441ae7c43";
+      hash = "sha256-1MPicW6JI5TrsmwtMuxOcdMj3YyGksmUmuBefuA2rJI=";
+    };
+    patches = [
+      (fetchpatch {
+        # special case macro redefinition should restore original definition #414
+        # - restore macro definitions
+        url = "https://github.com/shibatch/sleef/pull/414/commits/0944a608a9ba9735cbc836288e1286032aa2807f.patch";
+        hash = "sha256-uEHFlB0zZ55KT6fyrLrDdc1L6LgJ3KkKKO3p9ZZ6jAs=";
+      })
+      (fetchpatch {
+        # Fix gcc warnings #426
+        url = "https://github.com/shibatch/sleef/pull/426.patch";
+        hash = "sha256-K17H/I8VuLTS/ra6GF3MrlyPsyWJAslj4YZw7RLDhdU=";
+      })
+      (fetchpatch {
+        # Rename global variable to avoid duplicate definitions #454
+        url = "https://github.com/shibatch/sleef/pull/454.patch";
+        hash = "sha256-3nUtYDYzxP3hnp7OezpMpqz1ZPIP8JdyK5Uv3OzTOx4=";
+      })
+      (fetchpatch {
+        # Support MPFR 4.2.0 (#1)
+        url = "https://github.com/sifive/sifive-sleef/pull/1/commits/061e3db7a0c63909d9d2fa2af049621cb98cdf99.patch";
+        hash = "sha256-RljNWV/pEPRrSOauFL0iWGiNr+dnFciGIIdxwvdlnYw=";
+      })
+      (fetchpatch {
+        # always inline rempif (returns <2 x REAL>)
+        url = "https://github.com/shibatch/sleef/commit/963df4e540c51473fdd95e08f55d1adf208a2f9c.patch";
+        hash = "sha256-lpTIdZViaBKV504BzwdQIDwgfe8RxdmswSJlI6JvY5k=";
+      })
+    ];
+    postPatch =
+      # GLibc defines M_PIf, so we need to guard against redefinition.
+      ''
+        for file in src/{common/misc.h,libm-tester/testerutil.h}; do
+          substituteInPlace "$file" \
+            --replace \
+              '#define M_PIf ((float)M_PI)' \
+              "$(printf "#ifndef M_PIf\n#define M_PIf ((float)M_PI)\n#endif")"
+        done
+      ''
+      # Uses deprecated OpenSSL functions
+      + ''
+        substituteInPlace Configure.cmake \
+          --replace \
+            'set(FLAGS_WALL "' \
+            'set(FLAGS_WALL "-Wno-deprecated-declarations '
+      ''
+      # The tests are broken with GCC 12.0, so we disable them.
+      # In particular, the "tanf denormal/nonnumber test" fails.
+      + strings.optionalString (!enableCuda) ''
+        substituteInPlace src/libm-tester/tester.c \
+          --replace \
+            "$(printf '{\n      fprintf(stderr, "tanf denormal/nonnumber test : ");')" \
+            "$(printf '/* {\n      fprintf(stderr, "tanf denormal/nonnumber test : ");')" \
+          --replace \
+            "$(printf 'cmpDenorm_f(mpfr_tan, child_tanf, xa[i]);\n      showResult(success);\n    }')" \
+            "$(printf 'cmpDenorm_f(mpfr_tan, child_tanf, xa[i]);\n      showResult(success);\n    } */')"
+      ''
+      # These tests are broken on CUDA (they use the atan function, )
+      + strings.optionalString enableCuda ''
+        substituteInPlace src/libm-tester/CMakeLists.txt \
+          --replace \
+            'add_test_iut(iutcuda ' \
+            '# add_test_iut(iutcuda '
+        substituteInPlace src/quad-tester/CMakeLists.txt \
+          --replace \
+            'add_test_iut(qiutcuda ' \
+            '# add_test_iut(qiutcuda '
+      ''
+      # tester3 uses implicit function declarations
+      + strings.optionalString finalAttrs.doCheck ''
+        substituteInPlace Configure.cmake \
+          --replace \
+            'set(FLAGS_WALL "' \
+            'set(FLAGS_WALL "-Wno-implicit-function-declaration '
+      '';
+    nativeBuildInputs =
+      [
+        cmake
+        ninja
+      ]
+      ++ lists.optionals enableCuda [
+        autoAddOpenGLRunpathHook
+        cuda_nvcc
+      ];
+    buildInputs = lists.optionals enableCuda [cuda_cudart];
+    checkInputs = [
+      fftw
+      gmp
+      mpfr
+      openssl
+    ];
+    cmakeFlags =
+      [
+        "-DBUILD_DFT:BOOL=ON"
+        "-DBUILD_INLINE_HEADERS:BOOL=ON"
+        "-DBUILD_QUAD:BOOL=ON"
+        "-DBUILD_SCALAR_LIB:BOOL=ON"
+        "-DBUILD_SHARED_LIBS:BOOL=${setBool buildSharedLibs}"
+        "-DBUILD_TESTS:BOOL=${setBool finalAttrs.doCheck}"
+        "-DENABLE_CUDA:BOOL=${setBool enableCuda}"
+        "-DENABLE_CXX:BOOL=ON"
+        "-DENABLE_LTO:BOOL=OFF" # Exclusive with shared libs and doesn't seem handled well by GCC
+      ]
+      ++ lists.optionals enableCuda [
+        "-DCMAKE_C_COMPILER:FILEPATH=${backendStdenv.cc}/bin/cc"
+        "-DCMAKE_CUDA_ARCHITECTURES:STRING=${cudaArchitecturesString}"
+        "-DCMAKE_CXX_COMPILER:FILEPATH=${backendStdenv.cc}/bin/c++"
+      ];
+    # Takes a while to do the checks, so disabled by default.
+    doCheck = false;
+    meta = with lib; {
+      description = "SIMD Library for Evaluating Elementary Functions, vectorized libm and DFT";
+      homepage = "https://github.com/shibatch/sleef";
+      license = licenses.boost;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/tools/system/cpuinfo/default.nix b/pkgs/tools/system/cpuinfo/default.nix
new file mode 100644
index 000000000000..26ddc4e9d960
--- /dev/null
+++ b/pkgs/tools/system/cpuinfo/default.nix
@@ -0,0 +1,75 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  # checkInputs
+  gbenchmark,
+  gtest,
+  # Configuration options
+  buildTools ? false,
+  buildSharedLibs ? true,
+}: let
+  setBuildSharedLibrary = bool:
+    if bool
+    then "shared"
+    else "static";
+  setBool = bool:
+    if bool
+    then "ON"
+    else "OFF";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    strictDeps = true;
+    pname = "cpuinfo";
+    version = finalAttrs.src.rev;
+    outputs = [
+      "out"
+      "lib"
+    ];
+    src = fetchFromGitHub {
+      owner = "pytorch";
+      repo = finalAttrs.pname;
+      rev = "512e9d0258212d6759729330b445fa41f4fa0a49";
+      hash = "sha256-/wwEKX7ILhTpU6cFtpN5Gq4jIA8XaKnj82BM2FMtALQ=";
+    };
+    prePatch =
+      # Skip the tests that fail on NixOS
+      ''
+        substituteInPlace test/init.cc \
+          --replace \
+            'TEST(CORE, known_uarch) {' \
+            'TEST(CORE, DISABLED_known_uarch) {'
+      '';
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+
+    cmakeFlags = [
+      "-DUSE_SYSTEM_LIBS:BOOL=ON"
+      "-DCPUINFO_BUILD_BENCHMARKS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DCPUINFO_BUILD_MOCK_TESTS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DCPUINFO_BUILD_TOOLS:BOOL=${setBool buildTools}"
+      "-DCPUINFO_BUILD_UNIT_TESTS:BOOL=${setBool finalAttrs.doCheck}"
+      "-DCPUINFO_LIBRARY_TYPE:STRING=${setBuildSharedLibrary buildSharedLibs}"
+      "-DCPUINFO_RUNTIME_TYPE:STRING=${setBuildSharedLibrary buildSharedLibs}"
+    ];
+
+    doCheck = true;
+    checkInputs = [
+      gbenchmark
+      gtest
+    ];
+
+    meta = with lib; {
+      description = "CPU INFOrmation library";
+      homepage = "https://github.com/pytorch/cpuinfo";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [connorbaker];
+      platforms = platforms.all;
+    };
+  })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eec01562aa61..7005d8eb7d8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -548,6 +548,8 @@ with pkgs;
   cpm-cmake = callPackage ../development/tools/cpm-cmake { };
 
   cpu-x = callPackage ../applications/misc/cpu-x { };
+  
+  cpuinfo = callPackage ../tools/system/cpuinfo { };
 
   crackle = callPackage ../tools/networking/crackle { };
 
@@ -4297,6 +4299,8 @@ with pkgs;
 
   libtensorflow = python3.pkgs.tensorflow.libtensorflow;
 
+  libtorch = callPackage ../development/libraries/science/math/libtorch { };
+
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix {
     inherit (config) cudaSupport;
   };
@@ -24567,6 +24571,8 @@ with pkgs;
 
   protozero = callPackage ../development/libraries/protozero { };
 
+  pthreadpool = callPackage ../development/libraries/pthreadpool { };
+
   flatbuffers = callPackage ../development/libraries/flatbuffers { };
 
   nanopb = callPackage ../development/libraries/nanopb { };
@@ -25020,6 +25026,8 @@ with pkgs;
 
   slang = callPackage ../development/libraries/slang { };
 
+  sleef = callPackage ../development/libraries/sleef { };
+
   slibGuile = callPackage ../development/libraries/slib {
     scheme = guile;
   };
@@ -39154,10 +39162,18 @@ with pkgs;
 
   ecos = callPackage ../development/libraries/science/math/ecos { };
 
+  fbgemm = callPackage ../development/libraries/science/math/fbgemm { };
+
   flintqs = callPackage ../development/libraries/science/math/flintqs { };
 
+  fp16 = callPackage ../development/libraries/science/math/fp16 { };
+
+  fxdiv = callPackage ../development/libraries/science/math/fxdiv { };
+
   getdp = callPackage ../applications/science/math/getdp { stdenv = gcc10StdenvCompat; };
 
+  gloo = callPackage ../development/libraries/science/math/gloo { };
+
   gurobi = callPackage ../applications/science/math/gurobi { };
 
   jags = callPackage ../applications/science/math/jags { };
@@ -39260,6 +39276,8 @@ with pkgs;
 
   nauty = callPackage ../applications/science/math/nauty { };
 
+  onnx = callPackage ../development/libraries/science/math/onnx { };
+
   osi = callPackage ../development/libraries/science/math/osi { };
 
   or-tools = callPackage ../development/libraries/science/math/or-tools {
@@ -39290,6 +39308,10 @@ with pkgs;
 
   parmetis = callPackage ../development/libraries/science/math/parmetis { };
 
+  pocketfft = callPackage ../development/libraries/science/math/pocketfft { };
+
+  psimd = callPackage ../development/libraries/science/math/psimd { };
+
   QuadProgpp = callPackage ../development/libraries/science/math/QuadProgpp { };
 
   scs = callPackage ../development/libraries/science/math/scs { };
@@ -39330,6 +39352,8 @@ with pkgs;
 
   wcpg = callPackage ../development/libraries/science/math/wcpg { };
 
+  xnnpack = callPackage ../development/libraries/science/math/xnnpack { };
+
   zn_poly = callPackage ../development/libraries/science/math/zn_poly { };
 
   ### SCIENCE/MOLECULAR-DYNAMICS
