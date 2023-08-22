From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] arrayfire: try compiling with 64-bit openblas
Date: Tue, 22 Aug 2023 12:06:04 +0000
Message-ID: <250753.patch.f32e19928e81@nixpkgs.nixlore.dev>
In-Reply-To: <250753@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753/commits/f32e19928e81678b29d325cce48116a2b6254a6d
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrayfire/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index e957eed1c6d47..6aa9171fd59f2 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -16,6 +16,7 @@
 , lib
 , libGL
 , mesa
+, openblas
 , ocl-icd
 , opencl-clhpp
 , pkg-config
@@ -36,7 +37,7 @@
 , nvidiaComputeDrivers ? null
 }:
 
-assert blas.isILP64 == false;
+# assert blas.isILP64 == false;
 
 stdenv.mkDerivation rec {
   pname = "arrayfire";
@@ -163,7 +164,7 @@ stdenv.mkDerivation rec {
     '';
 
   buildInputs = [
-    blas
+    # blas
     boost.dev
     boost.out
     clblast
@@ -174,10 +175,11 @@ stdenv.mkDerivation rec {
     forge
     freeimage
     gtest
-    lapack
+    # lapack
     libGL
     ocl-icd
     opencl-clhpp
+    openblas
     span-lite
   ]
   ++ lib.optionals cudaSupport [
