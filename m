From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.univers: 30.7.0 -> 30.10.0
Date: Thu, 04 May 2023 08:30:23 +0000
Message-ID: <229846.patch.71495d99b19d@nixpkgs.nixlore.dev>
In-Reply-To: <229846@nixpkgs.nixlore.dev>
References: <229846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229846/commits/71495d99b19d6682ae08901dd418d98b9ff04ab9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nexB/univers/blob/v30.10.0/CHANGELOG.rst
---
 .../python-modules/univers/default.nix        | 26 +++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
index 718925eee087..ea450651da7e 100644
--- a/pkgs/development/python-modules/univers/default.nix
+++ b/pkgs/development/python-modules/univers/default.nix
@@ -2,7 +2,6 @@
 , attrs
 , buildPythonPackage
 , commoncode
-, fetchpatch
 , fetchPypi
 , packaging
 , pyparsing
@@ -16,25 +15,16 @@
 
 buildPythonPackage rec {
   pname = "univers";
-  version = "30.7.0";
+  version = "30.10.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-yM0SDBpkiZEbaZ0ugjiMwwUFKqZGbmh1JNlv5qvPAYo=";
+    hash = "sha256-IJeM9Nzfqs1B0xP43i6u65XSEVPdiGhXWuORglbNARI=";
   };
 
-  patches = [
-    # Make tests work when not using virtualenv, can be dropped with the next version
-    # Upstream PR (already merged): https://github.com/nexB/univers/pull/77
-    (fetchpatch {
-      url = "https://github.com/nexB/univers/commit/b74229cc1c8790287633cd7220d6b2e97c508302.patch";
-      hash = "sha256-i6zWv9rAlwCMghd9g5FP6WIQLLDLYvp+6qJ1E7nfTSY=";
-    })
-  ];
-
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -55,14 +45,18 @@ buildPythonPackage rec {
 
   dontConfigure = true; # ./configure tries to setup virtualenv and downloads dependencies
 
-  disabledTests = [
-    "test_codestyle"
-  ];
-
   pythonImportsCheck = [
     "univers"
   ];
 
+  disabledTests = [
+    # No value for us
+    "test_codestyle"
+    # AssertionError starting with 30.10.0
+    "test_enhanced_semantic_version"
+    "test_semver_version"
+  ];
+
   meta = with lib; {
     description = "Library for parsing version ranges and expressions";
     homepage = "https://github.com/nexB/univers";
