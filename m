From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.calysto: don't mix python versions
Date: Fri, 07 Apr 2023 20:58:41 +0000
Message-ID: <225219.patch.383737d5456a@nixpkgs.nixlore.dev>
In-Reply-To: <225219@nixpkgs.nixlore.dev>
References: <225219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225219/commits/383737d5456a9423042833a317f4a09f41946120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/calysto/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/calysto/default.nix b/pkgs/development/python-modules/calysto/default.nix
index 81a10066d29b..54f7eb044b7f 100644
--- a/pkgs/development/python-modules/calysto/default.nix
+++ b/pkgs/development/python-modules/calysto/default.nix
@@ -1,9 +1,14 @@
 { lib
-, python3
+, buildPythonPackage
 , fetchFromGitHub
+, metakernel
+, svgwrite
+, ipywidgets
+, cairosvg
+, numpy
 }:
 
-python3.pkgs.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "calysto";
   version = "1.0.6";
   format = "setuptools";
@@ -15,7 +20,7 @@ python3.pkgs.buildPythonPackage rec {
     hash = "sha256-lr/cHFshpFs/PGMCsa3FKMRPTP+eE9ziH5XCpV+KzO8=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = [
     metakernel
     svgwrite
     ipywidgets
@@ -23,7 +28,7 @@ python3.pkgs.buildPythonPackage rec {
     numpy
   ];
 
-  # Tests are failing not because of Nix.
+  # there are no tests
   doCheck = false;
 
   pythonImportsCheck = [ "calysto" ];
