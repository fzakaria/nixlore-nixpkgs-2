From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python310Packages.aiosomecomfort: 0.0.3 -> 0.0.6
Date: Fri, 03 Feb 2023 12:40:29 +0000
Message-ID: <214361.patch.ce693947e160@nixpkgs.nixlore.dev>
In-Reply-To: <214361@nixpkgs.nixlore.dev>
References: <214361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214361/commits/ce693947e1608be208faaf80ed280d70d71c42f7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mkmer/AIOSomecomfort/releases/tag/0.0.5
https://github.com/mkmer/AIOSomecomfort/releases/tag/0.0.6
---
 .../python-modules/aiosomecomfort/default.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/aiosomecomfort/default.nix b/pkgs/development/python-modules/aiosomecomfort/default.nix
index 104d404a6023..d89ada4a67e3 100644
--- a/pkgs/development/python-modules/aiosomecomfort/default.nix
+++ b/pkgs/development/python-modules/aiosomecomfort/default.nix
@@ -3,13 +3,11 @@
 , fetchFromGitHub
 , aiohttp
 , prettytable
-, mock
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "aiosomecomfort";
-  version = "0.0.3";
+  version = "0.0.6";
 
   format = "setuptools";
 
@@ -17,26 +15,19 @@ buildPythonPackage rec {
     owner = "mkmer";
     repo = "AIOSomecomfort";
     rev = "refs/tags/${version}";
-    hash = "sha256-Qw0KR934GS7AuT3nRYaunypt091fZLRioVbNOp9JesY=";
+    hash = "sha256-3p38gWCqQVYz3sgu6SgfPH+wH/ZH2Qg+tVXiARuUh7s=";
   };
 
-  postPatch = ''
-    # https://github.com/mkmer/AIOSomecomfort/issues/1
-    mv aiosomecomfort AIOSomecomfort
-  '';
-
   propagatedBuildInputs = [
     aiohttp
     prettytable
   ];
 
-  checkInputs = [
-    mock
-    pytestCheckHook
+  pythonImportsCheck = [
+    "aiosomecomfort"
   ];
 
-  # SyntaxError in test.py
-  doCheck = false;
+  doCheck = false; # tests only run on windows, due to WindowsSelectorEventLoopPolicy
 
   meta = {
     description = "AsyicIO client for US models of Honeywell Thermostats";
