From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.mkdocs-material: 8.4.3 -> 8.5.10
Date: Tue, 29 Nov 2022 12:49:10 +0000
Message-ID: <203592.patch.d3f0aa1b0a80@nixpkgs.nixlore.dev>
In-Reply-To: <203592@nixpkgs.nixlore.dev>
References: <203592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203592/commits/d3f0aa1b0a807d267313d3b9422f499230b22da0
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 .../mkdocs-material/default.nix               | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
index d82c1a654362..f668d33a0a10 100644
--- a/pkgs/development/python-modules/mkdocs-material/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -2,6 +2,9 @@
 , callPackage
 , buildPythonPackage
 , fetchFromGitHub
+, hatchling
+, hatch-nodejs-version
+, hatch-requirements-txt
 , jinja2
 , markdown
 , mkdocs
@@ -9,12 +12,17 @@
 , pygments
 , pymdown-extensions
 , pythonOlder
+, requests
 }:
 
-buildPythonPackage rec {
+let 
   pname = "mkdocs-material";
-  version = "8.4.3";
-  format = "setuptools";
+  version = "8.5.10";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "pyproject";
+  # format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -22,9 +30,15 @@ buildPythonPackage rec {
     owner = "squidfunk";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-ntArFD/wnoFC2vMS9WjiFP5/I1XklgSPGKGxFXxdNxs=";
+    hash = "sha256-2F82yHUBeFNibViWrqkirMaaE24p87Sf2AFRC/41R1s=";
   };
 
+  nativeBuildInputs = [
+    hatchling
+    hatch-nodejs-version
+    hatch-requirements-txt
+  ];
+
   propagatedBuildInputs = [
     jinja2
     markdown
@@ -32,6 +46,7 @@ buildPythonPackage rec {
     mkdocs-material-extensions
     pygments
     pymdown-extensions
+    requests
   ];
 
   # No tests for python
