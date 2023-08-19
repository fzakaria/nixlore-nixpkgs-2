From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.ml-dtypes: unpin build dependencies
Date: Sat, 19 Aug 2023 21:49:10 +0000
Message-ID: <250261.patch.5b7aa076a5f1@nixpkgs.nixlore.dev>
In-Reply-To: <250261@nixpkgs.nixlore.dev>
References: <250261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250261/commits/5b7aa076a5f1509b4dd9bac895f6a81780e81249
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also disable some failing tests on aarch64-darwin.
---
 .../python-modules/ml-dtypes/default.nix      | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
index c329196d51de..8c6a79d84d6c 100644
--- a/pkgs/development/python-modules/ml-dtypes/default.nix
+++ b/pkgs/development/python-modules/ml-dtypes/default.nix
@@ -1,12 +1,14 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, setuptools
-, pybind11
+, absl-py
 , numpy
+, pybind11
 , pytestCheckHook
-, absl-py
+, setuptools
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -27,9 +29,18 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'numpy~=' 'numpy>=' \
+      --replace 'pybind11~=' 'pybind11>=' \
+      --replace 'setuptools~=' 'setuptools>='
+  '';
+
   nativeBuildInputs = [
-    setuptools
+    numpy
     pybind11
+    setuptools
+    wheel
   ];
 
   propagatedBuildInputs = [
@@ -47,6 +58,14 @@ buildPythonPackage rec {
     rm -rf ./ml_dtypes
   '';
 
+  disabledTests = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+    # These tests have expected RuntimeWarning: invalid value encountered in cast
+    # that have not been ignored yet upstream
+    "testArgmax_bfloat16"
+    "testArgmin_bfloat16"
+    "testRoundTripToNumpy_bfloat16"
+  ];
+
   pythonImportsCheck = [
     "ml_dtypes"
   ];
