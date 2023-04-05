From: "Dmitriy Nikiforov" <tuningiposadka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] xmrig-cuda: remove unused var; fix cmake flags
Date: Wed, 05 Apr 2023 18:06:58 +0000
Message-ID: <224848.patch.45c961a6a031@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/45c961a6a031547a4247809ae3dfc487db719d98
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/xmrig-cuda.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
index ced605af53e9..72bc4527d8d6 100644
--- a/pkgs/applications/misc/xmrig/xmrig-cuda.nix
+++ b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
@@ -9,7 +9,6 @@
 with cudaPackages;
 
 let
-  libcudaDir = "/run/opengl-driver/lib";
   inherit (cudaPackages)
     autoAddOpenGLRunpathHook
     backendStdenv
@@ -32,9 +31,9 @@ backendStdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    autoAddOpenGLRunpathHook
     cuda_nvcc
     cuda_cccl
+    autoAddOpenGLRunpathHook
   ];
 
   buildInputs = [
@@ -43,15 +42,9 @@ backendStdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "WITH_CUDA=ON"
-    "WITH_NVML=ON"
-    # "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit}"
-    # "-DLIBCUDA_LIBRARY_DIR=${libcudaDir}"
+    "-DWITH_CUDA=ON"
+    "-DWITH_NVML=ON"
     "-DCUDA_LIB=${cuda_cudart}/lib/stubs/libcuda.so"
-    # "-DCUDA_CUDA_LIBRARY=${libcudaDir}/libcuda.so"
-    # "-DCUDA_CUDART_LIBRARY=${cuda_cudart}/lib/libcudart.so"
-    # "-DLIBNVRTC_LIBRARY_DIR=${cudatoolkit}/lib"
-    # "-DCUDA_NVRTC_LIB=${cudatoolkit}/lib/libnvrtc.so" # or from cuda_nvrtc?
     "-DCUDA_ARCH=${CUDA_ARCH}"
   ];
 
