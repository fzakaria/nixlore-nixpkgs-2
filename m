From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.dparse: Enable more tests
Date: Wed, 27 Jul 2022 09:49:59 +0000
Message-ID: <183086.patch.56fef3d8e126@nixpkgs.nixlore.dev>
In-Reply-To: <183086@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086/commits/56fef3d8e1268fa00a90bf61a78dc772e0bef53a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dparse/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
index 59fed703e227..7fba717e8fbc 100644
--- a/pkgs/development/python-modules/dparse/default.nix
+++ b/pkgs/development/python-modules/dparse/default.nix
@@ -6,6 +6,7 @@
 , pyyaml
 , packaging
 , pytestCheckHook
+, pipenv
 }:
 
 buildPythonPackage rec {
@@ -25,13 +26,11 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
+    pipenv
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # requires unpackaged dependency pipenv
-    "test_update_pipfile"
-  ];
+  pythonImportsCheck = [ "dparse" ];
 
   meta = with lib; {
     description = "A parser for Python dependency files";
