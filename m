From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.schema-salad: use optional-dependencies for black
Date: Tue, 28 Jun 2022 15:52:15 +0000
Message-ID: <179455.patch.90735c3e4a2d@nixpkgs.nixlore.dev>
In-Reply-To: <179455@nixpkgs.nixlore.dev>
References: <179455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179455/commits/90735c3e4a2d6d841c3b4263bf88636cffac5f2b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schema-salad/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index 995c7e206faf..1980b18dab84 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -32,9 +32,8 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    black
     pytestCheckHook
-  ];
+  ] ++ passthru.optional-dependencies.pycodegen;
 
   disabledTests = [
     # Setup for these tests requires network access
@@ -48,6 +47,10 @@ buildPythonPackage rec {
     "schema_salad"
   ];
 
+  passthru.optional-dependencies = {
+    pycodegen = [ black ];
+  };
+
   meta = with lib; {
     description = "Semantic Annotations for Linked Avro Data";
     homepage = "https://github.com/common-workflow-language/schema_salad";
