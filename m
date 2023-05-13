From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mkdocs: 1.4.2 -> 1.5.2
Date: Sat, 13 May 2023 20:56:00 +0000
Message-ID: <231738.patch.0a288a6bb7c5@nixpkgs.nixlore.dev>
In-Reply-To: <231738@nixpkgs.nixlore.dev>
References: <231738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231738/commits/0a288a6bb7c50c25b37b5850e8752978f2fd74c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mkdocs/mkdocs/releases/tag/1.5.2
---
 .../python-modules/mkdocs/default.nix         | 64 +++++++++----------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index ac3c2c851c63..bebc8b220f65 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -1,78 +1,77 @@
-{
-  # eval time deps
-  lib
+{ lib
+, babel
 , buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-
-# buildtime
-, hatchling
-
-# runtime deps
 , click
+, fetchFromGitHub
 , ghp-import
+, hatchling
 , importlib-metadata
 , jinja2
 , markdown
 , mergedeep
+, mock
 , packaging
+, pathspec
+, platformdirs
+, pythonOlder
 , pyyaml
 , pyyaml-env-tag
-, watchdog
-
-# testing deps
-, babel
-, mock
 , unittestCheckHook
+, watchdog
 }:
 
 buildPythonPackage rec {
   pname = "mkdocs";
-  version = "1.4.2";
+  version = "1.5.2";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "mkdocs";
+    repo = "mkdocs";
     rev = "refs/tags/${version}";
-    hash = "sha256-/NxiKbCd2acYcNe5ww3voM9SGVE2IDqknngqApkDbNs=";
+    hash = "sha256-9sV1bewsHVJEc2kTyGxDM6SjDTEKEc/HSY6gWBC5tvE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "Markdown >=3.2.1, <3.4" "Markdown"
-  '';
-
   nativeBuildInputs = [
     hatchling
   ];
 
   propagatedBuildInputs = [
     click
+    ghp-import
+    importlib-metadata
     jinja2
     markdown
     mergedeep
+    pathspec
+    packaging
+    platformdirs
     pyyaml
     pyyaml-env-tag
-    ghp-import
-    importlib-metadata
     watchdog
-    packaging
   ];
 
   nativeCheckInputs = [
-    unittestCheckHook
     babel
     mock
+    unittestCheckHook
   ];
 
-  unittestFlagsArray = [ "-v" "-p" "'*tests.py'" "mkdocs" ];
+  unittestFlagsArray = [
+    "-v"
+    "-p"
+    "'*tests.py'"
+    "mkdocs"
+  ];
 
-  pythonImportsCheck = [ "mkdocs" ];
+  pythonImportsCheck = [
+    "mkdocs"
+  ];
 
   meta = with lib; {
-    description = "Project documentation with Markdown / static website generator";
+    description = "Project documentation with Markdown";
     longDescription = ''
       MkDocs is a fast, simple and downright gorgeous static site generator that's
       geared towards building project documentation. Documentation source files
@@ -81,6 +80,7 @@ buildPythonPackage rec {
       MkDocs can also be used to generate general-purpose websites.
     '';
     homepage = "http://mkdocs.org/";
+    changelog = "https://github.com/mkdocs/mkdocs/releases/tag/${version}";
     license = licenses.bsd2;
     platforms = platforms.unix;
     maintainers = with maintainers; [ rkoe ];
