From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.levenshtein: fix 0.18.1 build
Date: Wed, 13 Apr 2022 21:32:18 +0000
Message-ID: <168547.patch.7ad5fe3d4346@nixpkgs.nixlore.dev>
In-Reply-To: <168547@nixpkgs.nixlore.dev>
References: <168547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168547/commits/7ad5fe3d4346d054312637ea1a212cea28441e13
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 .../python-modules/levenshtein/default.nix    | 42 ++++++++++++++++---
 1 file changed, 36 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index e5f743e0fe11..2ba032055e02 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -2,29 +2,52 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
-, pytestCheckHook
+, python
+, cmake
+, ninja
+, cython
+, scikit-build
+, setuptools
+, rapidfuzz-cpp
 , rapidfuzz
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "levenshtein";
   version = "0.18.1";
-  format = "setuptools";
+  format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "maxbachmann";
-    repo = "Levenshtein";
+    repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-3p9LM4tv45bqeTsuyngivqfd5uml7uqGB2ICKqPa0qY=";
+    fetchSubmodules = true;
+    sha256 = "sha256-WREYdD5MFOpCzH4BSceRpzQZdpi3Xxxn0DpMvDsNlGo=";
   };
 
   postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "rapidfuzz >= 1.8.2, < 1.9" "rapidfuzz"
+    substituteInPlace setup.py \
+      --replace ", < 3.0.0" ""
+
+    substituteInPlace pyproject.toml \
+      --replace "Cython==3.0.0a10" "Cython>=0.29.0"
   '';
 
+  nativeBuildInputs = [
+    cmake
+    ninja
+    cython
+    scikit-build
+    setuptools
+  ];
+
+  buildInputs = [
+    rapidfuzz-cpp
+  ];
+
   propagatedBuildInputs = [
     rapidfuzz
   ];
@@ -33,6 +56,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  dontUseCmakeConfigure = true;
+
+  cmakeFlags = [
+    "-DCMAKE_MODULE_PATH=${python.pkgs.scikit-build}/${python.sitePackages}/skbuild/resources/cmake"
+  ];
+
   pythonImportsCheck = [
     "Levenshtein"
   ];
@@ -42,5 +71,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/maxbachmann/Levenshtein";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ fab ];
+    platforms = platforms.all;
   };
 }
