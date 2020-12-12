From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aiosqlite: 0.12.0 -> 0.16.0
Date: Sat, 12 Dec 2020 18:55:20 +0000
Message-ID: <106778.patch.96ad9af555d5@nixpkgs.nixlore.dev>
In-Reply-To: <106778@nixpkgs.nixlore.dev>
References: <106778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106778/commits/96ad9af555d545dc85bf9305f43905081353ca60
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiosqlite/default.nix      | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aiosqlite/default.nix b/pkgs/development/python-modules/aiosqlite/default.nix
index e616a5363477..0b67f30dd503 100644
--- a/pkgs/development/python-modules/aiosqlite/default.nix
+++ b/pkgs/development/python-modules/aiosqlite/default.nix
@@ -1,32 +1,38 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, setuptools
+, typing-extensions
 , aiounittest
-, isPy27
-, pytest
+, coverage
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "aiosqlite";
-  version = "0.12.0";
-  disabled = isPy27;
+  version = "0.16.0";
+  format = "flit";
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
-    owner = "jreese";
+    owner = "omnilib";
     repo = pname;
     rev = "v${version}";
-    sha256 = "090vdv210zfry0bms5b3lmm06yhiyjb8ga96996cqs611l7c2a2j";
+    sha256 = "qdWD3yyN9E+SHecZrpD/MDGWBpsx95/14CY1ElBTbX4=";
   };
 
-  buildInputs = [
-    setuptools
+  propagatedBuildInputs = [
+    typing-extensions
   ];
 
   checkInputs = [
     aiounittest
+    coverage
   ];
 
+  checkPhase = ''
+    python -m coverage run -m aiosqlite.tests
+  '';
+
   meta = with lib; {
     description = "Asyncio bridge to the standard sqlite3 module";
     homepage = "https://github.com/jreese/aiosqlite";
