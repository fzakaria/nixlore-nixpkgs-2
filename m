From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.jsonschema-spec: 0.1.4 -> 0.2.2
Date: Sat, 01 Jul 2023 19:27:23 +0000
Message-ID: <240966.patch.951abff89b47@nixpkgs.nixlore.dev>
In-Reply-To: <240966@nixpkgs.nixlore.dev>
References: <240966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240966/commits/951abff89b470af4c449835732b9e61fdfa16fbc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p1c2u/jsonschema-spec/compare/refs/tags/0.1.4...0.2.2

Changelog: https://github.com/p1c2u/jsonschema-spec/releases/tag/0.2.2
---
 .../jsonschema-spec/default.nix               | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-spec/default.nix b/pkgs/development/python-modules/jsonschema-spec/default.nix
index 2d7d82fd6e46..b0f5f52a2c65 100644
--- a/pkgs/development/python-modules/jsonschema-spec/default.nix
+++ b/pkgs/development/python-modules/jsonschema-spec/default.nix
@@ -1,18 +1,21 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
-, poetry-core
 , jsonschema
 , pathable
+, poetry-core
+, pytestCheckHook
+, pythonOlder
 , pyyaml
+, referencing
+, requests
+, responses
 , typing-extensions
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "jsonschema-spec";
-  version = "0.1.4";
+  version = "0.2.2";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
@@ -20,7 +23,7 @@ buildPythonPackage rec {
     owner = "p1c2u";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-kLCV9WPWGrVgpbueafMVqtGmj3ifrBzTChE2kyxpyZk=";
+    hash = "sha256-cPGORXGOZK5JRhlSAOcvhC955PZj0Zr+EpCy/yQBaAU=";
   };
 
   postPatch = ''
@@ -35,13 +38,20 @@ buildPythonPackage rec {
     jsonschema
     pathable
     pyyaml
+    referencing
+    requests
     typing-extensions
   ];
 
   nativeCheckInputs = [
+    responses
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "jsonschema_spec"
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/p1c2u/jsonschema-spec/releases/tag/${version}";
     description = "JSONSchema Spec with object-oriented paths";
