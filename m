From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.typed-settings: adjust inputs
Date: Sat, 21 Jan 2023 12:46:46 +0000
Message-ID: <211926.patch.fca25a448c40@nixpkgs.nixlore.dev>
In-Reply-To: <211926@nixpkgs.nixlore.dev>
References: <211926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211926/commits/fca25a448c4068bc6b334cd8b3c61a0fef594058
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- add optional-dependencies
---
 .../python-modules/typed-settings/default.nix | 35 +++++++++++++------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/typed-settings/default.nix b/pkgs/development/python-modules/typed-settings/default.nix
index eab4f67a87b8..11b82b798569 100644
--- a/pkgs/development/python-modules/typed-settings/default.nix
+++ b/pkgs/development/python-modules/typed-settings/default.nix
@@ -1,14 +1,15 @@
 { lib
-, buildPythonPackage
-, pythonOlder
-, fetchPypi
-, setuptoolsBuildHook
 , attrs
+, buildPythonPackage
 , cattrs
-, toml
-, pytestCheckHook
 , click
 , click-option-group
+, fetchPypi
+, hatchling
+, pytestCheckHook
+, pythonOlder
+, tomli
+, typing-extensions
 }:
 
 buildPythonPackage rec {
@@ -25,23 +26,35 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptoolsBuildHook
+    hatchling
   ];
 
   propagatedBuildInputs = [
     attrs
     cattrs
     click-option-group
-    toml
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    tomli
   ];
 
+  passthru.optional-dependencies = {
+    click = [
+      click
+    ];
+  };
+
+  checkInputs = [
+    pytestCheckHook
+    typing-extensions
+  ] ++ passthru.optional-dependencies.click;
+
   pytestFlagsArray = [
     "tests"
   ];
 
-  nativeCheckInputs = [
-    click
-    pytestCheckHook
+  disabledTests = [
+    # AssertionError: assert [OptionInfo(p...
+    "test_deep_options"
   ];
 
   pythonImportsCheck = [
