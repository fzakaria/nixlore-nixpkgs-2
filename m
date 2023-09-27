From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.dparse: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:51 +0000
Message-ID: <257527.patch.36664ad0e080@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/36664ad0e080a470f60e08b35db143f9f0e0facc
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dparse/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
index 3c8b56a2c406..4b10e8f801a5 100644
--- a/pkgs/development/python-modules/dparse/default.nix
+++ b/pkgs/development/python-modules/dparse/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, toml
+, tomli
 , pyyaml
 , packaging
 , pytestCheckHook
@@ -21,9 +21,10 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    toml
     pyyaml
     packaging
+  ] ++ lib.optionals pythonOlder "3.11" [
+    tomli
   ];
 
   nativeCheckInputs = [
