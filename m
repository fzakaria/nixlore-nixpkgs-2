From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/38] nixos/all-tests.nix: Improve runTest for release.nix
Date: Fri, 16 Sep 2022 18:44:38 +0000
Message-ID: <191540.patch.3c09cb23639c@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/3c09cb23639c185f3b168b56bfc83ab3768dd1e0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and add runTestOn.
---
 nixos/tests/all-tests.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e0121fe6b6b8..eb13e33bd9aa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -27,6 +27,22 @@ let
   };
   evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
 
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
+
 in {
   _3proxy = handleTest ./3proxy.nix {};
   acme = handleTest ./acme.nix {};
