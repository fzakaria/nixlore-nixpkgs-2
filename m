From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click: 8.1.6 -> 8.1.7
Date: Wed, 04 Oct 2023 19:21:47 +0000
Message-ID: <259048.patch.e66b599a77bb@nixpkgs.nixlore.dev>
In-Reply-To: <259048@nixpkgs.nixlore.dev>
References: <259048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259048/commits/e66b599a77bb0c30adf845e4bca64957c58e00d4
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets/click/compare/8.1.6...8.1.7

Changelog: https://github.com/pallets/click/blob/8.1.7/CHANGES.rst
---
 pkgs/development/python-modules/click/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index 6d748af8b5a2..e990ad54db33 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , pythonOlder
-, fetchPypi
+, fetchFromGitHub
 , importlib-metadata
 , pytestCheckHook
 
@@ -15,12 +15,14 @@
 
 buildPythonPackage rec {
   pname = "click";
-  version = "8.1.6";
+  version = "8.1.7";
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SO6EmVGRlSegRb/jv3uqipWcQjE04aW5jAXCC6daHL0=";
+  src = fetchFromGitHub {
+    owner = "pallets";
+    repo = "click";
+    rev = version;
+    hash = "sha256-8YqIKRyw5MegnRwAO7YTCZateEFQFTH2PHpE8gTPTow=";
   };
 
   propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
@@ -42,6 +44,7 @@ buildPythonPackage rec {
       A Python package for creating beautiful command line interfaces in a
       composable way, with as little code as necessary.
     '';
+    changelog = "https://github.com/pallets/click/blob/${src.rev}/CHANGES.rst";
     license = licenses.bsd3;
     maintainers = with maintainers; [ nickcao ];
   };
