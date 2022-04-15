From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] magma: migrate to redist cuda packages
Date: Fri, 15 Apr 2022 03:02:56 +0000
Message-ID: <168745.patch.317b92ef60e4@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745/commits/317b92ef60e4488d6f0f4f0045b343309e5fad33
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/magma/default.nix  | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
index 73a81cb19445..27070b655611 100644
--- a/pkgs/development/libraries/science/math/magma/default.nix
+++ b/pkgs/development/libraries/science/math/magma/default.nix
@@ -1,10 +1,6 @@
-{ lib, stdenv, fetchurl, cmake, gfortran, ninja, cudaPackages, libpthreadstubs, lapack, blas }:
+{ lib, stdenv, fetchurl, cmake, gfortran, ninja, cudaPackages, libpthreadstubs, lapack, blas, symlinkJoin }:
 
-let
-  inherit (cudaPackages) cudatoolkit;
-in
-
-assert let majorIs = lib.versions.major cudatoolkit.version;
+assert let majorIs = cudaPackages.cudaMajorVersion;
        in majorIs == "9" || majorIs == "10" || majorIs == "11";
 
 let
@@ -37,8 +33,22 @@ let
     ];
   };
 
+  inherit (cudaPackages) cudaMajorVersion;
+  inherit (cudaPackages.cudatoolkit) cc;
+
+  cuda_joined = symlinkJoin {
+    name = "cuda-redist-${cudaPackages.cudaVersion}";
+    paths = with cudaPackages; [
+      cuda_nvcc
+      cuda_cudart # cuda_runtime.h
+      libcublas
+      libcusparse
+      cuda_nvprof # <cuda_profiler_api.h>
+    ];
+  };
+
   capabilityString = lib.strings.concatStringsSep ","
-    cudaCapabilities."cuda${lib.versions.major cudatoolkit.version}";
+    cudaCapabilities."cuda${cudaMajorVersion}";
 
 in stdenv.mkDerivation {
   pname = "magma";
@@ -51,14 +61,14 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [ gfortran cmake ninja ];
 
-  buildInputs = [ cudatoolkit libpthreadstubs lapack blas ];
+  buildInputs = [ libpthreadstubs lapack blas cuda_joined ];
 
   cmakeFlags = [ "-DGPU_TARGET=${capabilityString}" ];
 
   doCheck = false;
 
   preConfigure = ''
-    export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++
+    export CC=${cc}/bin/gcc CXX=${cc}/bin/g++
   '';
 
   enableParallelBuilding=true;
@@ -73,7 +83,6 @@ in stdenv.mkDerivation {
   };
 
   passthru = {
-    # TODO: leave just cudaPackages
-    inherit cudatoolkit cudaPackages;
+    inherit cudaPackages;
   };
 }
