From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] dolfin: move all required python packages to appended with-scoped list
Date: Sun, 07 Feb 2021 04:40:47 +0000
Message-ID: <112262.patch.485f3aae7ca4@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/485f3aae7ca40c28537f76e0ca51b62c07d3a26d
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dolfin/default.nix | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
index 4f8602fb30bf..58cd6f59e575 100644
--- a/pkgs/development/libraries/dolfin/default.nix
+++ b/pkgs/development/libraries/dolfin/default.nix
@@ -3,7 +3,6 @@
 , fetchurl
 , fetchpatch
 # - Python Dependencies
-, python3
 , python3Packages
 # Package Building
 , pkg-config
@@ -54,26 +53,27 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     boost
-    python3Packages.dijitso
     eigen
-    python3Packages.ffc
-    python3Packages.fiat
     hdf5
     mpi
-    python3Packages.numpy
     blas
     lapack
-    python3Packages.ply
-    python3
     scotch
-    python3Packages.six
-    python3Packages.sphinx
     suitesparse
     swig
-    python3Packages.sympy
-    python3Packages.ufl
     zlib
-  ];
+  ] ++ (with python3Packages; [
+    python
+    dijitso
+    ffc
+    fiat
+    numpy
+    ply
+    six
+    sphinx
+    sympy
+    ufl
+  ]);
 
   cmakeFlags = [
     "-DDOLFIN_CXX_FLAGS=-std=c++11"
