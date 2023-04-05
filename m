From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] xmrig-cuda: refactor
Date: Wed, 05 Apr 2023 18:06:57 +0000
Message-ID: <224848.patch.0c7802d46e96@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/0c7802d46e960829ee9ea8bb9b27a558fab46915
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/xmrig-cuda.nix | 43 ++++++++++++++-------
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 31 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
index e14aad9cbace..ced605af53e9 100644
--- a/pkgs/applications/misc/xmrig/xmrig-cuda.nix
+++ b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
@@ -1,17 +1,25 @@
 { stdenv
-, autoAddOpenGLRunpathHook
 , fetchFromGitHub
 , cmake
 , pkgs
 , tree
-, cudaArch ? 61
+, cudaPackages ? { }
 }:
 
+with cudaPackages;
+
 let
   libcudaDir = "/run/opengl-driver/lib";
+  inherit (cudaPackages)
+    autoAddOpenGLRunpathHook
+    backendStdenv
+    cudaFlags;
+
+  inherit (cudaFlags) dropDot cudaCapabilities;
+
+  CUDA_ARCH = builtins.concatStringsSep ";" (map dropDot cudaCapabilities);
 in
-stdenv.mkDerivation rec {
-  inherit (pkgs.cudaPackages) cudatoolkit cuda_cudart;
+backendStdenv.mkDerivation rec {
 
   version = "6.17.0";
   pname = "xmrig-cuda";
@@ -22,22 +30,29 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-vRVLmMgCG42btm0jcteZiftchjRZotBgT98znQV0I+k=";
   };
 
-  nativeBuildInputs = [ cmake autoAddOpenGLRunpathHook ];
+  nativeBuildInputs = [
+    cmake
+    autoAddOpenGLRunpathHook
+    cuda_nvcc
+    cuda_cccl
+  ];
 
   buildInputs = [
-    cudatoolkit
     cuda_cudart
+    cuda_nvrtc
   ];
 
   cmakeFlags = [
-    "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit}"
-    "-DLIBCUDA_LIBRARY_DIR=${libcudaDir}"
-    "-DCUDA_LIB=${libcudaDir}/libcuda.so"
-    "-DCUDA_CUDA_LIBRARY=${libcudaDir}/libcuda.so"
-    "-DCUDA_CUDART_LIBRARY=${cuda_cudart}/lib/libcudart.so"
-    "-DLIBNVRTC_LIBRARY_DIR=${cudatoolkit}/lib"
-    "-DCUDA_NVRTC_LIB=${cudatoolkit}/lib/libnvrtc.so" # or from cuda_nvrtc?
-    "-DCUDA_ARCH=${builtins.toString cudaArch}"
+    "WITH_CUDA=ON"
+    "WITH_NVML=ON"
+    # "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit}"
+    # "-DLIBCUDA_LIBRARY_DIR=${libcudaDir}"
+    "-DCUDA_LIB=${cuda_cudart}/lib/stubs/libcuda.so"
+    # "-DCUDA_CUDA_LIBRARY=${libcudaDir}/libcuda.so"
+    # "-DCUDA_CUDART_LIBRARY=${cuda_cudart}/lib/libcudart.so"
+    # "-DLIBNVRTC_LIBRARY_DIR=${cudatoolkit}/lib"
+    # "-DCUDA_NVRTC_LIB=${cudatoolkit}/lib/libnvrtc.so" # or from cuda_nvrtc?
+    "-DCUDA_ARCH=${CUDA_ARCH}"
   ];
 
   installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a8afdff022f..854fc842cae3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32164,6 +32164,8 @@ with pkgs;
 
   xmrig = darwin.apple_sdk_11_0.callPackage ../applications/misc/xmrig { };
 
+  xmrig-cuda = darwin.apple_sdk_11_0.callPackage ../applications/misc/xmrig/xmrig-cuda.nix { };
+
   xmrig-mo = darwin.apple_sdk_11_0.callPackage ../applications/misc/xmrig/moneroocean.nix { };
 
   xmrig-proxy = darwin.apple_sdk_11_0.callPackage ../applications/misc/xmrig/proxy.nix { };
