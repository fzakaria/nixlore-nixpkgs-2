From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pythran: add changelog to meta
Date: Fri, 27 Jan 2023 07:42:45 +0000
Message-ID: <212913.patch.4a93b3335875@nixpkgs.nixlore.dev>
In-Reply-To: <212913@nixpkgs.nixlore.dev>
References: <212913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212913/commits/4a93b3335875b2a41776bb7136b31907241b0761
X-GitHub-Login: ksonj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update disabled
---
 .../python-modules/pythran/default.nix            | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
index 6d6aa156db49..d25e7b033736 100644
--- a/pkgs/development/python-modules/pythran/default.nix
+++ b/pkgs/development/python-modules/pythran/default.nix
@@ -7,7 +7,7 @@
 , gast
 , numpy
 , beniget
-, isPy3k
+, pythonOlder
 , substituteAll
 }:
 
@@ -17,12 +17,15 @@ let
 in buildPythonPackage rec {
   pname = "pythran";
   version = "0.11.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "serge-sans-paille";
     repo = "pythran";
     rev = version;
-    sha256 = "sha256-F9gUZOTSuiqvfGoN4yQqwUg9mnCeBntw5eHO7ZnjpzI=";
+    hash = "sha256-F9gUZOTSuiqvfGoN4yQqwUg9mnCeBntw5eHO7ZnjpzI=";
   };
 
   patches = [
@@ -52,11 +55,11 @@ in buildPythonPackage rec {
   # Test suite is huge and has a circular dependency on scipy.
   doCheck = false;
 
-  disabled = !isPy3k;
-
-  meta = {
+  meta = with lib; {
     description = "Ahead of Time compiler for numeric kernels";
     homepage = "https://github.com/serge-sans-paille/pythran";
-    license = lib.licenses.bsd3;
+    changelog = "https://github.com/serge-sans-paille/pythran/blob/${version}/Changelog";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
 }
