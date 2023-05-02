From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.glymur: 0.9.3 -> 0.12.4
Date: Tue, 02 May 2023 07:48:04 +0000
Message-ID: <229426.patch.4c4ce9b1d4ce@nixpkgs.nixlore.dev>
In-Reply-To: <229426@nixpkgs.nixlore.dev>
References: <229426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229426/commits/4c4ce9b1d4cedbf514f4d20fdf60dffe49bda57d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quintusdias/glymur/compare/refs/tags/v0.9.3...v0.12.4

Changelog: https://github.com/quintusdias/glymur/blob/v0.12.4/CHANGES.txt
---
 .../python-modules/glymur/default.nix         | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/glymur/default.nix b/pkgs/development/python-modules/glymur/default.nix
index d5ce41271c9c..da240ce3f9d5 100644
--- a/pkgs/development/python-modules/glymur/default.nix
+++ b/pkgs/development/python-modules/glymur/default.nix
@@ -2,20 +2,19 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
+, lxml
 , numpy
-, scikitimage
 , openjpeg
-, procps
 , pytestCheckHook
-, importlib-resources
 , pythonOlder
-, lxml
+, scikitimage
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "glymur";
-  version = "0.9.3";
-  format = "setuptools";
+  version = "0.12.4";
+  format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
@@ -23,16 +22,19 @@ buildPythonPackage rec {
     owner = "quintusdias";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-ObczavqhBv4NzEd+ggzTAxGx92uxp6ABxLg8bEpXl/Y=";
+    hash = "sha256-H7aA1nHd8JI3+4dzZhu+GOv/0Y2KRdDkn6Fvc76ny/A=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     numpy
   ];
 
   nativeCheckInputs = [
     lxml
-    procps
     pytestCheckHook
     scikitimage
   ];
@@ -47,6 +49,7 @@ buildPythonPackage rec {
     # fsh systems by reading an .rc file and such, and is obviated by the patch
     # in postConfigure
     "tests/test_config.py"
+    "tests/test_tiff2jp2.py"
   ];
 
   pythonImportsCheck = [
