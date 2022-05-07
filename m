From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Apply suggestions from code review
Date: Sat, 07 May 2022 17:55:19 +0000
Message-ID: <171979.patch.8a2bf6e5a4c4@nixpkgs.nixlore.dev>
In-Reply-To: <171979@nixpkgs.nixlore.dev>
References: <171979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171979/commits/8a2bf6e5a4c4a129a8c2a12bd6aa1ea8575fb302
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/reportengine/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/reportengine/default.nix b/pkgs/development/python-modules/reportengine/default.nix
index adea7367dc4b..d64f0a3a93ab 100644
--- a/pkgs/development/python-modules/reportengine/default.nix
+++ b/pkgs/development/python-modules/reportengine/default.nix
@@ -24,10 +24,11 @@ buildPythonPackage rec {
     sha256 = "eb612994b7f364e872301b4569b544648e95e587d803284ddb5610efc8f2170f";
   };
 
-  buildInputs = [ flit ];
+  nativeBuildInputs = [ flit ];
+
   propagatedBuildInputs = [
     jinja2
-    ruamel_yaml
+    ruamel-yaml
     matplotlib
     pandas
     pygments
@@ -35,13 +36,14 @@ buildPythonPackage rec {
     curio
   ];
 
-  pythonImportsCheck = [ "reportengine" ];
   checkInputs = [
     hypothesis
     pandoc
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "reportengine" ];
+
   meta = with lib; {
     description = "A framework for declarative data analysis";
     homepage = "https://github.com/NNPDF/reportengine/";
