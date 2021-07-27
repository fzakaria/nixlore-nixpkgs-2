From: "Vladimir Korolev" <balodja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sundials: options controlling which solvers to build
Date: Tue, 27 Jul 2021 21:52:36 +0000
Message-ID: <131741.patch.ec6fa860a8f5@nixpkgs.nixlore.dev>
In-Reply-To: <131741@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741/commits/ec6fa860a8f5f4185c6a9c51b9aa5e27a5c65733
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/sundials/default.nix            | 54 ++++++++++++-------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
index 3536ebd586e4..3031c908d4f2 100644
--- a/pkgs/development/libraries/sundials/default.nix
+++ b/pkgs/development/libraries/sundials/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , cmake
 , fetchurl
 , python
@@ -8,6 +9,12 @@
 , suitesparse
 , lapackSupport ? true
 , kluSupport ? true
+, enableCvode ? true
+, enableCvodes ? true
+, enableArkode ? true
+, enableIda ? true
+, enableIdas ? true
+, enableKinsol ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -26,13 +33,15 @@ stdenv.mkDerivation rec {
   buildInputs = [
     python
   ]
-    ++ lib.optionals (lapackSupport)
+  ++ lib.optionals (lapackSupport)
     # Check that the same index size is used for both libraries
-    (assert (blas.isILP64 == lapack.isILP64); [
-      gfortran
-      blas
-      lapack
-    ])
+    (
+      assert (blas.isILP64 == lapack.isILP64); [
+        gfortran
+        blas
+        lapack
+      ]
+    )
   # KLU support is based on Suitesparse.
   # It is tested upstream according to the section 1.1.4 of
   # [INSTALL_GUIDE.pdf](https://raw.githubusercontent.com/LLNL/sundials/master/INSTALL_GUIDE.pdf)
@@ -49,15 +58,22 @@ stdenv.mkDerivation rec {
     "-DENABLE_KLU=ON"
     "-DKLU_INCLUDE_DIR=${suitesparse.dev}/include"
     "-DKLU_LIBRARY_DIR=${suitesparse}/lib"
-  ] ++ [(
-    # Use the correct index type according to lapack and blas used. They are
-    # already supposed to be compatible but we check both for extra safety. 64
-    # should be the default but we prefer to be explicit, for extra safety.
-    if blas.isILP64 then
-      "-DSUNDIALS_INDEX_SIZE=64"
-    else
-      "-DSUNDIALS_INDEX_SIZE=32"
-  )]
+  ] ++ [
+    (
+      # Use the correct index type according to lapack and blas used. They are
+      # already supposed to be compatible but we check both for extra safety. 64
+      # should be the default but we prefer to be explicit, for extra safety.
+      if blas.isILP64 then
+        "-DSUNDIALS_INDEX_SIZE=64"
+      else
+        "-DSUNDIALS_INDEX_SIZE=32"
+    )
+  ] ++ lib.optional (!enableCvode) "-DBUILD_CVODE=OFF"
+  ++ lib.optional (!enableCvodes) "-DBUILD_CVODES=OFF"
+  ++ lib.optional (!enableArkode) "-DBUILD_ARKODE=OFF"
+  ++ lib.optional (!enableIda) "-DBUILD_IDA=OFF"
+  ++ lib.optional (!enableIdas) "-DBUILD_IDAS=OFF"
+  ++ lib.optional (!enableKinsol) "-DBUILD_KINSOL=OFF"
   ;
 
   doCheck = true;
@@ -65,9 +81,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Suite of nonlinear differential/algebraic equation solvers";
-    homepage    = "https://computation.llnl.gov/projects/sundials";
-    platforms   = platforms.all;
+    homepage = "https://computation.llnl.gov/projects/sundials";
+    platforms = platforms.all;
     maintainers = with maintainers; [ idontgetoutmuch ];
-    license     = licenses.bsd3;
+    license = licenses.bsd3;
   };
 }
