From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.aiocontextvars: use pytestCheckHook
Date: Sat, 10 Dec 2022 09:52:45 +0000
Message-ID: <205430.patch.df500fa527cc@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/df500fa527cc384f2f1802e700ecee5616e539d8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and specify format.
---
 .../python-modules/aiocontextvars/default.nix    | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aiocontextvars/default.nix b/pkgs/development/python-modules/aiocontextvars/default.nix
index 0ae4349afb4f..f673e86bbacc 100644
--- a/pkgs/development/python-modules/aiocontextvars/default.nix
+++ b/pkgs/development/python-modules/aiocontextvars/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pytest-runner
-, pytest
+, pytestCheckHook
 , pytest-asyncio
 , sqlalchemy
 , isPy27
@@ -11,6 +11,7 @@
 buildPythonPackage rec {
   pname = "aiocontextvars";
   version = "0.2.2";
+  format = "setuptools";
   disabled = isPy27;
 
   src = fetchFromGitHub {
@@ -24,17 +25,14 @@ buildPythonPackage rec {
     pytest-runner
   ];
 
-  checkInputs = [
-    pytest
-    pytest-asyncio
-  ];
-
   propagatedBuildInputs = [
     sqlalchemy
+  ];
 
-  checkPhase = ''
-    pytest
-  '';
+  checkInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
 
   meta = with lib; {
     description = "Asyncio support for PEP-567 contextvars backport";
