From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.slither-analyzer: 0.9.1 -> 0.9.2
Date: Sat, 14 Jan 2023 16:37:44 +0000
Message-ID: <210730.patch.f5de0ca52ecc@nixpkgs.nixlore.dev>
In-Reply-To: <210730@nixpkgs.nixlore.dev>
References: <210730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210730/commits/f5de0ca52ecc9363d0653927683a90fe9e79a634
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crytic/slither/releases/tag/0.9.2
---
 .../python-modules/slither-analyzer/default.nix        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
index 4654b67cac4b..ef2a897de21e 100644
--- a/pkgs/development/python-modules/slither-analyzer/default.nix
+++ b/pkgs/development/python-modules/slither-analyzer/default.nix
@@ -1,11 +1,12 @@
 { lib
 , stdenv
 , buildPythonPackage
+, crytic-compile
 , fetchFromGitHub
 , makeWrapper
-, pythonOlder
-, crytic-compile
+, packaging
 , prettytable
+, pythonOlder
 , setuptools
 , solc
 , withSolc ? false
@@ -13,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "slither-analyzer";
-  version = "0.9.1";
+  version = "0.9.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -22,7 +23,7 @@ buildPythonPackage rec {
     owner = "crytic";
     repo = "slither";
     rev = "refs/tags/${version}";
-    hash = "sha256-u9uA4eq6gYQXHhZ1ruk1vkEIRTKsgN87zENuR1Fhew4=";
+    hash = "sha256-Co3BFdLmSIMqlZVEPJHYH/Cf7oKYSZ+Ktbnd5RZGmfE=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +32,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     crytic-compile
+    packaging
     prettytable
     setuptools
   ];
