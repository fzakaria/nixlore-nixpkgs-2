From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.torch: asserts -> meta.broken
Date: Wed, 26 Jul 2023 10:32:56 +0000
Message-ID: <245516.patch.4d2272c5ea0f@nixpkgs.nixlore.dev>
In-Reply-To: <245516@nixpkgs.nixlore.dev>
References: <245516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245516/commits/4d2272c5ea0f1907553dd70b145fc2c083738fda
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/default.nix          | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 912628bf9497..e999cf1669b4 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -55,13 +55,6 @@ let
   inherit (cudaPackages) cudatoolkit cudaFlags cudnn nccl;
 in
 
-assert cudaSupport -> stdenv.isLinux;
-assert cudaSupport -> (cudaPackages.cudaMajorVersion == "11");
-
-# confirm that cudatoolkits are sync'd across dependencies
-assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
-assert !cudaSupport || magma.cudaPackages.cudatoolkit == cudatoolkit;
-
 let
   setBool = v: if v then "1" else "0";
 
@@ -418,6 +411,16 @@ in buildPythonPackage rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ teh thoughtpolice tscholak ]; # tscholak esp. for darwin-related builds
     platforms = with platforms; linux ++ lib.optionals (!cudaSupport && !rocmSupport) darwin;
-    broken = rocmSupport && cudaSupport; # CUDA and ROCm are mutually exclusive
+    broken =
+      let
+        mutuallyExclusiveAccelerators = rocmSupport && cudaSupport;
+        unsupportedCuda = cudaSupport && (lib.versionOlder cudaPackages.cudaVersion "11");
+        cudaUnsupportedPlatform = cudaSupport && !stdenv.isLinux;
+
+        mpiCudaSynchronized = mpi.cudatoolkit == cudaPackages.cudatoolkit;
+        magmaCudaSynchronized = magma.cudaPackages.cudatoolkit == cudaPackages.cudatoolkit;
+        cudaUnsynchronized = cudaSupport && (!mpiCudaSynchronized || !magmaCudaSynchronized);
+      in
+      mutuallyExclusiveAccelerators || unsupportedCuda || cudaUnsynchronized;
   };
 }
