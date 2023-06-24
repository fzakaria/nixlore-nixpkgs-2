From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.jaraco-abode: 5.0.1 -> 5.1.0
Date: Sat, 24 Jun 2023 02:13:32 +0000
Message-ID: <239503.patch.7b3ec70a8307@nixpkgs.nixlore.dev>
In-Reply-To: <239503@nixpkgs.nixlore.dev>
References: <239503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239503/commits/7b3ec70a8307bf2ab65ce34a489e2e39d9b282ca
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.abode/compare/refs/tags/v5.0.1...v5.1.0

Changelog: https://github.com/jaraco/jaraco.abode/blob/refs/tags/v5.1.0/CHANGES.rst
---
 .../python-modules/jaraco-abode/default.nix          | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
index 053f77cddfb4..343464d175d2 100644
--- a/pkgs/development/python-modules/jaraco-abode/default.nix
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, fetchPypi
 , setuptools
 , setuptools-scm
 , requests
@@ -19,15 +18,16 @@
 , bx-py-utils
 , platformdirs
 , jaraco_itertools
+, jaraco_functools
 , pytestCheckHook
 , requests-mock
 }:
 
 buildPythonPackage rec {
   pname = "jaraco-abode";
-  version = "5.0.1";
+  version = "5.1.0";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   format = "pyproject";
 
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "jaraco";
     repo = "jaraco.abode";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vKlvZrgRKv2C43JLfl4Wum4Icz9yOKEaB6qKapZ0rwQ=";
+    hash = "sha256-guLgmhjFgYLRZsQ0j92NXkktZ80bwVvMUJLZeg3dgxE=";
   };
 
   postPatch = ''
@@ -48,7 +48,7 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   propagatedBuildInputs = [
     requests
@@ -65,6 +65,7 @@ buildPythonPackage rec {
     bx-py-utils
     platformdirs
     jaraco_itertools
+    jaraco_functools
   ];
 
   pythonImportsCheck = [ "jaraco.abode" ];
@@ -83,6 +84,7 @@ buildPythonPackage rec {
     "test_cookies"
     "test_empty_cookies"
     "test_invalid_cookies"
+    "test_camera_capture_no_control_URLs"
   ];
 
   meta = with lib; {
