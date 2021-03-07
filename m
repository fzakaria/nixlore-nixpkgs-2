From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/81] pythonPackages.anytree: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:01 +0000
Message-ID: <115303.patch.f2609218cee6@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/f2609218cee61955f2969271f63d5c56bc36bbe4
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
