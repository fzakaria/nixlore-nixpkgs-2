From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pycodestyle: 2.10.0 -> 2.11.0
Date: Sun, 30 Jul 2023 16:52:06 +0000
Message-ID: <246217.patch.31b7bf1daff5@nixpkgs.nixlore.dev>
In-Reply-To: <246217@nixpkgs.nixlore.dev>
References: <246217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246217/commits/31b7bf1daff582e56247ff4297f27658afc81917
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/PyCQA/pycodestyle/blob/2.11.0/CHANGES.txt
---
 .../python-modules/pycodestyle/default.nix    | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pycodestyle/default.nix b/pkgs/development/python-modules/pycodestyle/default.nix
index 250537774c2a..80d9fa383068 100644
--- a/pkgs/development/python-modules/pycodestyle/default.nix
+++ b/pkgs/development/python-modules/pycodestyle/default.nix
@@ -1,8 +1,7 @@
 { buildPythonPackage
 , pythonOlder
-, fetchPypi
+, fetchFromGitHub
 , lib
-, python
 , pytestCheckHook
 }:
 
@@ -10,30 +9,27 @@ buildPythonPackage rec {
   pname = "pycodestyle";
   version = "2.11.0";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-JZvMF4V9ios7SiMnMkt55fAgoTwWB0Zw+cjI+HLqdtA=";
+  src = fetchFromGitHub {
+    owner = "PyCQA";
+    repo = "pycodestyle";
+    rev = "refs/tags/${version}";
+    hash = "sha256-a+PkSTMGd5rhzC8YANqXTmpgvjRP6d5julunFdVRh+g=";
   };
 
   pythonImportsCheck = [
     "pycodestyle"
   ];
 
-  nativCheckInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
   ];
 
-  # https://github.com/PyCQA/pycodestyle/blob/2.11.0/tox.ini#L16
-  postCheck = ''
-    ${python.interpreter} -m pycodestyle --statistics pycodestyle.py
-  '';
-
   meta = with lib; {
-    changelog = "https://github.com/PyCQA/pycodestyle/blob/${version}/CHANGES.txt";
+    changelog = "https://github.com/PyCQA/pycodestyle/blob/${src.rev}/CHANGES.txt";
     description = "Python style guide checker";
     homepage = "https://pycodestyle.pycqa.org/";
     license = licenses.mit;
