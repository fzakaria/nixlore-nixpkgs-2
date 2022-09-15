From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.clize: add setuptools to nativeBuildInputs
Date: Thu, 15 Sep 2022 14:30:40 +0000
Message-ID: <191339.patch.14fbd3df87c3@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339/commits/14fbd3df87c31f0f1a261a57e6a7f45195427e08
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relax attrs constraints and use pyproject format.
---
 pkgs/development/python-modules/clize/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index 1b0caeaaf266..f1e5b16320b6 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -2,6 +2,9 @@
 , buildPythonPackage
 , fetchPypi
 
+# build
+, setuptools
+
 # propagtes
 , sigtools
 , six
@@ -21,6 +24,7 @@
 buildPythonPackage rec {
   pname = "clize";
   version = "4.2.1";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
@@ -29,9 +33,14 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "docutils ~= 0.17.0" "docutils"
+      --replace "docutils ~= 0.17.0" "docutils" \
+      --replace "attrs>=19.1.0,<22" "attrs>=19.1.0"
   '';
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     attrs
     docutils
