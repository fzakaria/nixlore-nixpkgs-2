From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/79] lexicon: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:02:05 +0000
Message-ID: <115365.patch.20d04161de78@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/20d04161de788cab0fe4230fe725d837e6c4224f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/lexicon/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/admin/lexicon/default.nix b/pkgs/tools/admin/lexicon/default.nix
index 6c105cf9b335..65724c11c360 100644
--- a/pkgs/tools/admin/lexicon/default.nix
+++ b/pkgs/tools/admin/lexicon/default.nix
@@ -7,7 +7,7 @@ let
   py = python3.override {
     packageOverrides = self: super: {
       # until https://github.com/ags-slc/localzone/issues/1 gets resolved
-      dnspython = super.dnspython.overridePythonAttrs(oldAttrs: rec {
+      dnspython = super.dnspython.overridePythonAttrs (oldAttrs: rec {
         pname = "dnspython";
         version = "1.16.0";
         # since name is defined from the previous derivation, need to override
@@ -21,13 +21,13 @@ let
         };
       });
 
-      localzone = super.localzone.overridePythonAttrs(oldAttrs: rec {
+      localzone = super.localzone.overridePythonAttrs (oldAttrs: rec {
         meta = oldAttrs.meta // { broken = false; };
       });
     };
   };
 in
-  with py.pkgs;
+with py.pkgs;
 
 buildPythonApplication rec {
   pname = "lexicon";
@@ -64,15 +64,15 @@ buildPythonApplication rec {
 
   checkInputs = [
     mock
-    pytest
+    pytestCheckHook
     pytestcov
     pytest_xdist
     vcrpy
   ];
 
-  checkPhase = ''
-    pytest --ignore=lexicon/tests/providers/test_auto.py
-  '';
+  disabledTestPaths = [
+    "lexicon/tests/providers/test_auto.py"
+  ];
 
   meta = with lib; {
     description = "Manipulate DNS records on various DNS providers in a standardized way";
