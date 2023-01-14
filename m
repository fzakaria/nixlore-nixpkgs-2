From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.crytic-compile: 0.2.4 -> 0.3.0
Date: Sat, 14 Jan 2023 16:37:43 +0000
Message-ID: <210730.patch.1be7748c0db9@nixpkgs.nixlore.dev>
In-Reply-To: <210730@nixpkgs.nixlore.dev>
References: <210730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210730/commits/1be7748c0db9ba1ab7eedc9a1ebcf1201f5a0ecf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crytic/crytic-compile/releases/tag/0.3.0
---
 .../python-modules/crytic-compile/default.nix          | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
index c840eb020380..c717ea22691f 100644
--- a/pkgs/development/python-modules/crytic-compile/default.nix
+++ b/pkgs/development/python-modules/crytic-compile/default.nix
@@ -1,14 +1,16 @@
 { lib
 , buildPythonPackage
+, cbor2
 , fetchFromGitHub
-, pythonOlder
+, pycryptodome
 , pysha3
+, pythonOlder
 , setuptools
 }:
 
 buildPythonPackage rec {
   pname = "crytic-compile";
-  version = "0.2.4";
+  version = "0.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -17,10 +19,12 @@ buildPythonPackage rec {
     owner = "crytic";
     repo = "crytic-compile";
     rev = "refs/tags/${version}";
-    hash = "sha256-phb4Y8CUxuHsNt43oKsgDAZTraNauPkcYQtzcsiWyy8=";
+    hash = "sha256-4iTvtu2TmxvLTyWm4PV0+yV1fRLYpJHZNBgjy1MFLjM=";
   };
 
   propagatedBuildInputs = [
+    cbor2
+    pycryptodome
     pysha3
     setuptools
   ];
