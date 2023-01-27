From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cvxopt: use openblas for darwin
Date: Fri, 27 Jan 2023 16:22:17 +0000
Message-ID: <212983.patch.c3a5af19e7ea@nixpkgs.nixlore.dev>
In-Reply-To: <212983@nixpkgs.nixlore.dev>
References: <212983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212983/commits/c3a5af19e7eaa8767ddede234edd5343ad4fe590
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cvxopt/default.nix          | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index 0bb4e8dbcbe6..c546d11ec3f6 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -1,8 +1,10 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , fetchPypi
 , isPyPy
 , python
+, openblas
 , blas
 , lapack # build segfaults with 64-bit blas
 , suitesparse
@@ -28,13 +30,23 @@ buildPythonPackage rec {
     sha256 = "sha256-ALGyMvnR+QLVeKnXWBS2f6AgdY1a5CLijKjO9iafpcY=";
   };
 
-  buildInputs = [ blas lapack ];
+  buildInputs = (if stdenv.isDarwin then [ openblas ] else [ blas lapack ]);
+  doCheck = !stdenv.isDarwin;
 
   # similar to Gsl, glpk, fftw there is also a dsdp interface
   # but dsdp is not yet packaged in nixpkgs
-  preConfigure = ''
+  preConfigure = (if stdenv.isDarwin then
+  ''
+    export CVXOPT_BLAS_LIB=openblas
+    export CVXOPT_LAPACK_LIB=openblas
+  ''
+  else
+  ''
     export CVXOPT_BLAS_LIB=blas
     export CVXOPT_LAPACK_LIB=lapack
+  '') +
+  ''
+    export CVXOPT_BUILD_DSDP=0
     export CVXOPT_SUITESPARSE_LIB_DIR=${lib.getLib suitesparse}/lib
     export CVXOPT_SUITESPARSE_INC_DIR=${lib.getDev suitesparse}/include
   '' + lib.optionalString withGsl ''
