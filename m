From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python310Packages.ossfs: 2023.1.0 -> 2023.4.0
Date: Tue, 14 Mar 2023 08:50:24 +0000
Message-ID: <221132.patch.02f05bbf9207@nixpkgs.nixlore.dev>
In-Reply-To: <221132@nixpkgs.nixlore.dev>
References: <221132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221132/commits/02f05bbf9207253b26737a9f175b6a496a018265
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: fsspec/ossfs@refs/tags/2023.1.0...2023.4.0

Changelog: https://github.com/fsspec/ossfs/releases/tag/2023.4.0
---
 pkgs/development/python-modules/ossfs/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ossfs/default.nix b/pkgs/development/python-modules/ossfs/default.nix
index f149920afb7a..d43d6663c48f 100644
--- a/pkgs/development/python-modules/ossfs/default.nix
+++ b/pkgs/development/python-modules/ossfs/default.nix
@@ -1,16 +1,17 @@
 { lib
+, aiooss2
 , buildPythonPackage
 , fetchFromGitHub
 , fsspec
 , oss2
 , pythonOlder
-, setuptools-scm
 , pythonRelaxDepsHook
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "ossfs";
-  version = "2023.3.0";
+  version = "2023.4.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -19,12 +20,13 @@ buildPythonPackage rec {
     owner = "fsspec";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-E+SVH4MUTHHhvopEydiPKTmzazHm6mzjEWd2zp4XGvs=";
+    hash = "sha256-xYxoEU4+XyiEZThLEyRVHNFg7Bc6jrYEEtq8o+4PtnY=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   pythonRelaxDeps = [
+    "aiooss2"
     "fsspec"
     "oss2"
   ];
@@ -35,6 +37,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    aiooss2
     fsspec
     oss2
   ];
