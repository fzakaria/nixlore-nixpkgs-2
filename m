From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/79] pythonPackages.anytree: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:00:55 +0000
Message-ID: <115365.patch.3a58cda4f0a1@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/3a58cda4f0a1d127290bc890d2e535ed13973463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anytree/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/anytree/default.nix b/pkgs/development/python-modules/anytree/default.nix
index c11833ba5793..1f638fc2648a 100644
--- a/pkgs/development/python-modules/anytree/default.nix
+++ b/pkgs/development/python-modules/anytree/default.nix
@@ -42,10 +42,10 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook nose ];
 
-  pytestFlagsArray = lib.optionals (pythonOlder "3.4") [
+  disabledTestPaths = lib.optionals (pythonOlder "3.4") [
     # Use enums, which aren't available pre-python3.4
-    "--ignore=tests/test_resolver.py"
-    "--ignore=tests/test_search.py"
+    "tests/test_resolver.py"
+    "tests/test_search.py"
   ];
 
   meta = with lib; {
