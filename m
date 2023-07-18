From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python310Packages.jsonschema: run tests with pytest
Date: Tue, 18 Jul 2023 08:34:20 +0000
Message-ID: <244135.patch.d9c4b673b6b6@nixpkgs.nixlore.dev>
In-Reply-To: <244135@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135/commits/d9c4b673b6b64da50e7ce3087c8a7c9bd12bf89a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest has less dependencies and better integration like disabling tests
is super easy
---
 pkgs/development/python-modules/jsonschema/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
index 133822275601..a23e3a5b931c 100644
--- a/pkgs/development/python-modules/jsonschema/default.nix
+++ b/pkgs/development/python-modules/jsonschema/default.nix
@@ -8,10 +8,10 @@
 , importlib-resources
 , jsonschema-specifications
 , pkgutil-resolve-name
+, pytestCheckHook
 , pythonOlder
 , referencing
 , rpds-py
-, twisted
 
 # optionals
 , fqdn
@@ -81,14 +81,9 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    twisted
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    export JSON_SCHEMA_TEST_SUITE=json
-    trial jsonschema
-  '';
-
   pythonImportsCheck = [
     "jsonschema"
   ];
