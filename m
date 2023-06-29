From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.jaraco-abode: 5.0.1 -> 5.1.0
Date: Thu, 29 Jun 2023 12:25:16 +0000
Message-ID: <240527.patch.9b5dc4c95f2f@nixpkgs.nixlore.dev>
In-Reply-To: <240527@nixpkgs.nixlore.dev>
References: <240527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240527/commits/9b5dc4c95f2fe881565234c35446b82e487fa03c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.abode/compare/refs/tags/v5.0.1...v5.1.0

Changelog: https://github.com/jaraco/jaraco.abode/blob/5.1.0/CHANGES.rst
---
 .../python-modules/jaraco-abode/default.nix   | 41 ++++++++++---------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
index 053f77cddfb4..eda1bd94c65c 100644
--- a/pkgs/development/python-modules/jaraco-abode/default.nix
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -1,41 +1,40 @@
 { lib
 , buildPythonPackage
-, pythonOlder
+, bx-py-utils
+, colorlog
 , fetchFromGitHub
 , fetchPypi
-, setuptools
-, setuptools-scm
-, requests
-, lomond
-, colorlog
-, keyring
-, requests-toolbelt
+, importlib-resources
+, jaraco_classes
 , jaraco_collections
+, jaraco_itertools
 , jaraco-context
-, jaraco_classes
 , jaraco-net
+, keyring
+, lomond
 , more-itertools
-, importlib-resources
-, bx-py-utils
 , platformdirs
-, jaraco_itertools
 , pytestCheckHook
+, pythonOlder
+, requests
 , requests-mock
+, requests-toolbelt
+, setuptools
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "jaraco-abode";
-  version = "5.0.1";
+  version = "5.1.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
-  format = "pyproject";
-
   src = fetchFromGitHub {
     owner = "jaraco";
     repo = "jaraco.abode";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vKlvZrgRKv2C43JLfl4Wum4Icz9yOKEaB6qKapZ0rwQ=";
+    hash = "sha256-guLgmhjFgYLRZsQ0j92NXkktZ80bwVvMUJLZeg3dgxE=";
   };
 
   postPatch = ''
@@ -67,13 +66,15 @@ buildPythonPackage rec {
     jaraco_itertools
   ];
 
-  pythonImportsCheck = [ "jaraco.abode" ];
-
   nativeCheckInputs = [
     pytestCheckHook
     requests-mock
   ];
 
+  pythonImportsCheck = [
+    "jaraco.abode"
+  ];
+
   preCheck = ''
     export HOME=$TEMP
   '';
@@ -83,10 +84,12 @@ buildPythonPackage rec {
     "test_cookies"
     "test_empty_cookies"
     "test_invalid_cookies"
+    # Issue with the regex
+    "test_camera_capture_no_control_URLs"
   ];
 
   meta = with lib; {
-    changelog = "https://github.com/jaraco/jaraco.abode/blob/${src.rev}/CHANGES.rst";
+    changelog = "https://github.com/jaraco/jaraco.abode/blob/${version}/CHANGES.rst";
     homepage = "https://github.com/jaraco/jaraco.abode";
     description = "Library interfacing to the Abode home security system";
     license = licenses.mit;
