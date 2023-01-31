From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyct: add changelog to meta
Date: Tue, 31 Jan 2023 21:44:40 +0000
Message-ID: <213857.patch.1870a22b034c@nixpkgs.nixlore.dev>
In-Reply-To: <213857@nixpkgs.nixlore.dev>
References: <213857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213857/commits/1870a22b034c449f679180b6fea38387a33927ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/pyct/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyct/default.nix b/pkgs/development/python-modules/pyct/default.nix
index 9dedd84349bb..3a00c7819881 100644
--- a/pkgs/development/python-modules/pyct/default.nix
+++ b/pkgs/development/python-modules/pyct/default.nix
@@ -1,9 +1,9 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy27
 , param
 , pytestCheckHook
+, pythonOlder
 , pyyaml
 , requests
 }:
@@ -11,10 +11,13 @@
 buildPythonPackage rec {
   pname = "pyct";
   version = "0.5.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-3Z9KxcvY43w1LAQDYGLTxfZ+/sdtQEdh7xawy/JqpqA=";
+    hash = "sha256-3Z9KxcvY43w1LAQDYGLTxfZ+/sdtQEdh7xawy/JqpqA=";
   };
 
   propagatedBuildInputs = [
@@ -27,8 +30,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  doCheck = !isPy27;
-
   pythonImportsCheck = [
     "pyct"
   ];
@@ -36,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "ClI for Python common tasks for users";
     homepage = "https://github.com/pyviz/pyct";
+    changelog = "https://github.com/pyviz-dev/pyct/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ costrouc ];
   };
