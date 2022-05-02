From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.poetry-dynamic-versioning: update inputs
Date: Mon, 02 May 2022 13:48:21 +0000
Message-ID: <171254.patch.75f801a8b1b1@nixpkgs.nixlore.dev>
In-Reply-To: <171254@nixpkgs.nixlore.dev>
References: <171254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171254/commits/75f801a8b1b1b933c754e95250e8b4392e44ddef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../poetry-dynamic-versioning/default.nix     | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
index 7b445ae6a125..b662452d8a0b 100644
--- a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
@@ -1,15 +1,15 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
-, pytestCheckHook
-, pythonOlder
 , dunamai
+, fetchFromGitHub
 , jinja2
 , markupsafe
 , poetry-core
-, pytest
+, pytestCheckHook
+, pythonOlder
 , tomlkit
 }:
+
 buildPythonPackage rec {
   pname = "poetry-dynamic-versioning";
   version = "0.15.0";
@@ -24,16 +24,20 @@ buildPythonPackage rec {
     hash = "sha256-RHCP5SakizURg5MwD96Bxs/NvoTdPSCKWVYt5m4meLA=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  nativeBuildInputs = [
+    poetry-core
+  ];
 
   propagatedBuildInputs = [
     dunamai
-    tomlkit
     jinja2
     markupsafe
+    tomlkit
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  checkInputs = [
+    pytestCheckHook
+  ];
 
   disabledTests = [
     # these require .git, but leaveDotGit = true doesn't help
@@ -41,7 +45,9 @@ buildPythonPackage rec {
     "test__get_version__format_jinja"
   ];
 
-  pythonImportsCheck = [ "poetry_dynamic_versioning" ];
+  pythonImportsCheck = [
+    "poetry_dynamic_versioning"
+  ];
 
   meta = with lib; {
     description = "Plugin for Poetry to enable dynamic versioning based on VCS tags";
