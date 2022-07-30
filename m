From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.lark: Enable more tests
Date: Sat, 30 Jul 2022 10:49:16 +0000
Message-ID: <183950.patch.8377a22472cb@nixpkgs.nixlore.dev>
In-Reply-To: <183950@nixpkgs.nixlore.dev>
References: <183950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183950/commits/8377a22472cbd04728217cf88d2c992e4ae2f9d6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lark/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lark/default.nix b/pkgs/development/python-modules/lark/default.nix
index 8fc32539d69d..62123032a5d4 100644
--- a/pkgs/development/python-modules/lark/default.nix
+++ b/pkgs/development/python-modules/lark/default.nix
@@ -4,6 +4,7 @@
 , python
 , regex
 , pytestCheckHook
+, js2py
 }:
 
 buildPythonPackage rec {
@@ -27,10 +28,9 @@ buildPythonPackage rec {
     "lark.grammars"
   ];
 
-  checkInputs = [ pytestCheckHook ];
-
-  disabledTestPaths = [
-    "tests/test_nearley/test_nearley.py"  # requires unpackaged Js2Py library
+  checkInputs = [
+    js2py
+    pytestCheckHook
   ];
 
   meta = with lib; {
