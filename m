From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.archspec: 0.1.4 -> 0.2.0
Date: Sat, 07 Jan 2023 23:52:27 +0000
Message-ID: <209595.patch.ebd1b2eb1811@nixpkgs.nixlore.dev>
In-Reply-To: <209595@nixpkgs.nixlore.dev>
References: <209595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209595/commits/ebd1b2eb181193c350216b7aeab5042f0d801f4c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/archspec/archspec.git/compare/refs/tags/v0.1.4...v0.2.0

Changelog: https://github.com/archspec/archspec/releases/tag/v0.2.0
---
 .../python-modules/archspec/default.nix         | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/archspec/default.nix b/pkgs/development/python-modules/archspec/default.nix
index fc873f5ad870..54c5d323ca89 100644
--- a/pkgs/development/python-modules/archspec/default.nix
+++ b/pkgs/development/python-modules/archspec/default.nix
@@ -1,24 +1,26 @@
 { lib
 , buildPythonPackage
+, click
 , fetchFromGitHub
+, jsonschema
 , poetry-core
-, click
-, six
 , pytestCheckHook
-, jsonschema
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "archspec";
-  version = "0.1.4";
+  version = "0.2.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     fetchSubmodules = true;
-    hash = "sha256-ScigEpYNArveqi5tlqiA7LwsVs2RkjT+GChxhSy/ndw=";
+    hash = "sha256-Zu7/zx3FTVJVGpAdRDdnLBokeodspZg6ou/GBaqz4XY=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +29,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     click
-    six
   ];
 
   checkInputs = [
@@ -42,7 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library for detecting, labeling, and reasoning about microarchitectures";
     homepage = "https://archspec.readthedocs.io/";
-    changelog = "";
+    changelog = "https://github.com/archspec/archspec/releases/tag/v0.2.0";
     license = with licenses; [ mit asl20 ];
     maintainers = with maintainers; [ atila ];
   };
