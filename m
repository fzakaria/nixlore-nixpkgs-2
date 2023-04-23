From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.tinycss: add pythonImportsCheck
Date: Sun, 23 Apr 2023 08:29:50 +0000
Message-ID: <227751.patch.cf197c7d49f6@nixpkgs.nixlore.dev>
In-Reply-To: <227751@nixpkgs.nixlore.dev>
References: <227751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227751/commits/cf197c7d49f669d88b3919f72bf9998ca00b70f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch to pytestCheckHook
- don't get coverage
- never run speedup tests
---
 .../python-modules/tinycss/default.nix        | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/tinycss/default.nix b/pkgs/development/python-modules/tinycss/default.nix
index 2f69fedb2476..108c989b7de5 100644
--- a/pkgs/development/python-modules/tinycss/default.nix
+++ b/pkgs/development/python-modules/tinycss/default.nix
@@ -1,11 +1,9 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, pytest
-, python
-, cython
 , cssutils
-, isPyPy
+, cython
+, fetchPypi
+, pytestCheckHook
 , pythonOlder
 }:
 
@@ -21,26 +19,36 @@ buildPythonPackage rec {
     hash = "sha256-EjBvtQ5enn6u74S4Au2HdIi6gONcZyhn9UjAkkp2cW4=";
   };
 
-  nativeCheckInputs = [ pytest ];
-  propagatedBuildInputs = [ cssutils ];
+  postPatch = ''
+    sed -i "/--cov/d" setup.cfg
+  '';
+
   nativeBuildInputs = [
     cython
   ];
 
+  propagatedBuildInputs = [
+    cssutils
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   preBuild = ''
-    # Force cython to re-generate this file. If it is present, cython will
+    # Force Cython to re-generate this file. If it is present, Cython will
     # think it is "up to date" even though it was generated with an older,
-    # incompatible version of cython. See
+    # incompatible version of Cython. See
     # https://github.com/Kozea/tinycss/issues/17.
     rm tinycss/speedups.c
   '';
 
-  checkPhase = ''
-    py.test $out/${python.sitePackages}
-  '';
+  # Disable Cython tests
+  TINYCSS_SKIP_SPEEDUPS_TESTS = true;
 
-  # Disable Cython tests for PyPy
-  TINYCSS_SKIP_SPEEDUPS_TESTS = pkgs.lib.optional isPyPy true;
+  pythonImportsCheck = [
+    "tinycss"
+  ];
 
   meta = with lib; {
     description = "Complete yet simple CSS parser for Python";
