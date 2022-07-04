From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/57] nixos/all-tests.nix: Improve runTest for release.nix
Date: Mon, 04 Jul 2022 02:12:47 +0000
Message-ID: <180071.patch.7c410c27c8d1@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/7c410c27c8d19183d76e8dc80c185517d2e93bba
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and add runTestOn.
---
 nixos/tests/all-tests.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 27b9e8dc5d4d..9cbf05e75647 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -27,7 +27,21 @@ let
   };
   evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
 
-  runTest = (import ../lib/testing-python.nix { inherit system pkgs; }).runTest;
+  inherit
+    (rec {
+      doRunTest = (import ../lib/testing-python.nix { inherit system pkgs; }).runTest;
+      findTests = tree:
+        if tree?recurseForDerivations && tree.recurseForDerivations
+        then mapAttrs (k: findTests) (builtins.removeAttrs tree ["recurseForDerivations"])
+        else callTest ({ test = tree; });
+      runTest = arg: let r = doRunTest arg; in findTests r;
+      runTestOn = systems: arg:
+        if elem system systems then runTest arg
+        else {};
+    })
+    runTest
+    runTestOn
+    ;
 
 in {
   _3proxy = handleTest ./3proxy.nix {};
