From: "Jason Miller" <jcmiller@pdtpartners.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apply pr comments
Date: Mon, 26 Jun 2023 22:51:38 +0000
Message-ID: <240015.patch.c19e4174fbda@nixpkgs.nixlore.dev>
In-Reply-To: <240015@nixpkgs.nixlore.dev>
References: <240015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240015/commits/c19e4174fbda5531cfd23fe4a99b403e20c7c9b3
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/nccl/tests.nix     | 39 ++++++++++---------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/science/math/nccl/tests.nix b/pkgs/development/libraries/science/math/nccl/tests.nix
index 48be5eb22c3a..69e45a6aee09 100644
--- a/pkgs/development/libraries/science/math/nccl/tests.nix
+++ b/pkgs/development/libraries/science/math/nccl/tests.nix
@@ -1,38 +1,40 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, which
+{ config
 , cudaPackages
+, fetchFromGitHub
+, lib
 , mpiSupport ? false
 , mpi
+, stdenv
+, which
 }:
 
-assert mpiSupport -> mpi != null;
-
-with cudaPackages;
-
-cudaPackages.backendStdenv.mkDerivation rec {
+cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
 
   pname = "nccl-tests";
   version = "2.13.6";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
-    repo = pname;
-    rev = "v${version}";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
     hash = "sha256-3gSBQ0g6mnQ/MFXGflE+BqqrIUoiBgp8+fWRQOvLVkw=";
   };
 
-  nativeBuildInputs = [ which cuda_nvcc ];
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cudaPackages.cuda_nvcc
+    which
+  ];
 
   buildInputs = [
-    cuda_cudart
-    nccl
+    cudaPackages.cuda_cudart
+    cudaPackages.nccl
   ] ++ lib.optional mpiSupport mpi;
 
   makeFlags = [
-    "CUDA_HOME=${cudatoolkit}"
-    "NCCL_HOME=${nccl}"
+    "CUDA_HOME=${cudaPackages.cuda_nvcc}"
+    "NCCL_HOME=${cudaPackages.nccl}"
   ] ++ lib.optionals mpiSupport [
     "MPI=1"
   ];
@@ -45,10 +47,11 @@ cudaPackages.backendStdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Tests to check both the performance and the correctness of NVIDIA NCCL operations.";
+    description = "Tests to check both the performance and the correctness of NVIDIA NCCL operations";
     homepage = "https://github.com/NVIDIA/nccl-tests";
     platforms = [ "x86_64-linux" ];
     license = licenses.bsd3;
+    broken = !config.cudaSupport || (mpiSupport && mpi == null);
     maintainers = with maintainers; [ jmillerpdt ];
   };
-}
+})
