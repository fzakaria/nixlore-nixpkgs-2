From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.rich-pixels: relax pillow constraint
Date: Fri, 18 Aug 2023 12:37:38 +0000
Message-ID: <249952.patch.a6f3c36b3469@nixpkgs.nixlore.dev>
In-Reply-To: <249952@nixpkgs.nixlore.dev>
References: <249952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249952/commits/a6f3c36b346996e05504866c2f6d8705c6e7f301
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update ordering
---
 .../python-modules/rich-pixels/default.nix    | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/rich-pixels/default.nix b/pkgs/development/python-modules/rich-pixels/default.nix
index 2c9249b886b3..3cc30fb84914 100644
--- a/pkgs/development/python-modules/rich-pixels/default.nix
+++ b/pkgs/development/python-modules/rich-pixels/default.nix
@@ -1,11 +1,13 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, pillow
 , poetry-core
 , pytestCheckHook
-, syrupy
-, pillow
+, pythonOlder
+, pythonRelaxDepsHook
 , rich
+, syrupy
 }:
 
 buildPythonPackage rec {
@@ -13,32 +15,38 @@ buildPythonPackage rec {
   version = "2.1.1";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "darrenburns";
     repo = "rich-pixels";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-zI6jtEdmBAEGxyASo/6fiHdzwzoSwXN7A5x1CmYS5qc=";
   };
 
+  pythonRelaxDeps = [
+    "pillow"
+  ];
+
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
+  propagatedBuildInputs = [
+    pillow
+    rich
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
+    pytestCheckHook
     syrupy
   ];
 
-  propagatedBuildInputs = [
-    pillow
-    rich
+  pythonImportsCheck = [
+    "rich_pixels"
   ];
 
-  pythonImportsCheck = [ "rich_pixels" ];
-
   meta = with lib; {
     description = "A Rich-compatible library for writing pixel images and ASCII art to the terminal";
     homepage = "https://github.com/darrenburns/rich-pixels";
