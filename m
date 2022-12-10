From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyproject-metadata: 0.5.0 -> 0.6.1
Date: Sat, 10 Dec 2022 13:46:15 +0000
Message-ID: <205470.patch.12afcda3c0f9@nixpkgs.nixlore.dev>
In-Reply-To: <205470@nixpkgs.nixlore.dev>
References: <205470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205470/commits/12afcda3c0f9d04dbdda5bfda02da28e5404484b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FFY00/python-pyproject-metadata/blob/0.6.1/CHANGELOG.rst
---
 .../pyproject-metadata/default.nix               | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyproject-metadata/default.nix b/pkgs/development/python-modules/pyproject-metadata/default.nix
index 0108c087c934..d94db44e4403 100644
--- a/pkgs/development/python-modules/pyproject-metadata/default.nix
+++ b/pkgs/development/python-modules/pyproject-metadata/default.nix
@@ -1,21 +1,24 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, setuptools
-, wheel
 , packaging
 , pytestCheckHook
+, pythonOlder
+, setuptools
 , tomli
+, wheel
 }:
 
 buildPythonPackage rec {
   pname = "pyproject-metadata";
-  version = "0.5.0";
+  version = "0.6.1";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi rec {
     inherit pname version;
-    hash = "sha256-6YN9I3V8XJ//+19/N8+be8LZc30OlZt/XV8YmVFulww=";
+    hash = "sha256-tfsJVDpkqRFl3+hXlnWfnkFe3Clr602zPR7PeGaoYr0=";
   };
 
   nativeBuildInputs = [
@@ -29,12 +32,17 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
+  ] ++ lib.optionals (pythonOlder "3.11") [
     tomli
   ];
 
   # Many broken tests, and missing test files
   doCheck = false;
 
+  pythonImportsCheck = [
+    "pyproject_metadata"
+  ];
+
   meta = with lib; {
     description = "PEP 621 metadata parsing";
     homepage = "https://github.com/FFY00/python-pyproject-metadata";
