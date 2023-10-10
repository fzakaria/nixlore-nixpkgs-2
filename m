From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.bitstring: 4.0.2 -> 4.1.2
Date: Tue, 10 Oct 2023 07:26:16 +0000
Message-ID: <260163.patch.56f1edccbe5d@nixpkgs.nixlore.dev>
In-Reply-To: <260163@nixpkgs.nixlore.dev>
References: <260163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260163/commits/56f1edccbe5df883555351b192d0139ff4a923d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/scott-griffiths/bitstring/releases/tag/bitstring-4.1.2
---
 .../python-modules/bitstring/default.nix      | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bitstring/default.nix b/pkgs/development/python-modules/bitstring/default.nix
index a61a159a71ec..f92b409b3b5f 100644
--- a/pkgs/development/python-modules/bitstring/default.nix
+++ b/pkgs/development/python-modules/bitstring/default.nix
@@ -1,4 +1,5 @@
 { lib
+, bitarray
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
@@ -8,25 +9,33 @@
 
 buildPythonPackage rec {
   pname = "bitstring";
-  version = "4.0.2";
+  version = "4.1.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "scott-griffiths";
-    repo = pname;
+    repo = "bitstring";
     rev = "bitstring-${version}";
-    hash = "sha256-LghfDjf/Z1dEU0gjH1cqMb04ChnW+aGDjmN+RAhMWW8=";
+    hash = "sha256-e4OnXwEuXz5m8d2PZOL5zDw8iGEzUg8LLk+xs/eGleA=";
   };
 
   nativeBuildInputs = [
     setuptools
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  propagatedBuildInputs = [
+    bitarray
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
 
-  pythonImportsCheck = [ "bitstring" ];
+  pythonImportsCheck = [
+    "bitstring"
+  ];
 
   meta = with lib; {
     description = "Module for binary data manipulation";
