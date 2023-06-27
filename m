From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.numpy: speedup tests with pytest-xdist, cleanup
Date: Tue, 27 Jun 2023 16:04:47 +0000
Message-ID: <240152.patch.fa58fe62fee0@nixpkgs.nixlore.dev>
In-Reply-To: <240152@nixpkgs.nixlore.dev>
References: <240152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240152/commits/fa58fe62fee004ddde8ff26cd5afc4d86570a272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index d96d2c13515e..c106b716a5fa 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -5,6 +5,7 @@
 , gfortran
 , hypothesis
 , pytest
+, pytest-xdist
 , typing-extensions
 , blas
 , lapack
@@ -18,7 +19,7 @@ assert (!blas.isILP64) && (!lapack.isILP64);
 let
   cfg = writeTextFile {
     name = "site.cfg";
-    text = (lib.generators.toINI {} {
+    text = lib.generators.toINI {} {
       ${blas.implementation} = {
         include_dirs = "${lib.getDev blas}/include:${lib.getDev lapack}/include";
         library_dirs = "${blas}/lib:${lapack}/lib";
@@ -35,7 +36,7 @@ let
         library_dirs = "${blas}/lib";
         runtime_library_dirs = "${blas}/lib";
       };
-    });
+    };
   };
 in buildPythonPackage rec {
   pname = "numpy";
@@ -76,6 +77,7 @@ in buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest
+    pytest-xdist
     hypothesis
     typing-extensions
   ];
