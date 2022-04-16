From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pipdate: update inputs
Date: Sat, 16 Apr 2022 16:03:16 +0000
Message-ID: <168935.patch.106f3ae3e4f1@nixpkgs.nixlore.dev>
In-Reply-To: <168935@nixpkgs.nixlore.dev>
References: <168935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168935/commits/106f3ae3e4f179f55a6187530ce8efa39acfd36c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/pipdate/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pipdate/default.nix b/pkgs/development/python-modules/pipdate/default.nix
index 378419119c20..7fdb0f51aa03 100644
--- a/pkgs/development/python-modules/pipdate/default.nix
+++ b/pkgs/development/python-modules/pipdate/default.nix
@@ -4,6 +4,7 @@
 , pythonOlder
 , appdirs
 , importlib-metadata
+, packaging
 , requests
 , rich
 , setuptools
@@ -14,20 +15,24 @@ buildPythonPackage rec {
   pname = "pipdate";
   version = "0.5.6";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-G2t+wsVGj7cDbsnWss7XqKU421WqygPzAZkhbTu9Jks=";
+    hash = "sha256-G2t+wsVGj7cDbsnWss7XqKU421WqygPzAZkhbTu9Jks=";
   };
 
-  nativeBuildInputs = [ wheel ];
+  nativeBuildInputs = [
+    wheel
+  ];
 
   propagatedBuildInputs = [
     appdirs
     requests
     rich
     setuptools
+    packaging
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ];
@@ -35,6 +40,10 @@ buildPythonPackage rec {
   # Tests require network access and pythonImportsCheck requires configuration file
   doCheck = false;
 
+  pythonImportsCheck = [
+    "pipdate"
+  ];
+
   meta = with lib; {
     description = "pip update helpers";
     homepage = "https://github.com/nschloe/pipdate";
