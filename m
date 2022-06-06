From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/35] nixos/testing: Move entrypoint to nixos/lib + doc
Date: Mon, 06 Jun 2022 14:17:08 +0000
Message-ID: <176557.patch.3e6dac85984b@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/3e6dac85984b4d1a66e93a50c0fafa44763f3945
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/writing-nixos-tests.section.md | 5 +++--
 nixos/lib/testing/default.nix                               | 1 +
 nixos/tests/make-test-python.nix                            | 3 +--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index d80e314e6251..7b8f6361180b 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -49,7 +49,8 @@ Tests that are part of NixOS are added to [`nixos/tests/all-tests.nix`](https://
   hostname = runTest ./hostname.nix;
 ```
 
-Overrides can be added by defining an anonymous module in `all-tests.nix`.
+Overrides can be added by defining an anonymous module in `nixos/tests/all-tests.nix`.
+For the purpose of constructing a test matrix, use the `matrix` options instead.
 
 ```nix
   hostname = runTest {
@@ -80,7 +81,7 @@ nixos-lib.runTest {
 }
 ```
 
-`runTest` returns a derivation that runs the test.
+`runTest` returns a derivation that runs the test, or a tree of attribute sets containing such derivations.
 
 ## Configuring the nodes {#sec-nixos-test-nodes}
 
diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index 7b676ed4591b..ee9fec9e07c9 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -14,6 +14,7 @@ let
     ./name.nix
     ./network.nix
     ./nodes.nix
+    ./params.nix
     ./pkgs.nix
     ./run.nix
     ./testScript.nix
diff --git a/nixos/tests/make-test-python.nix b/nixos/tests/make-test-python.nix
index 7281b29b24f5..28569f1d2955 100644
--- a/nixos/tests/make-test-python.nix
+++ b/nixos/tests/make-test-python.nix
@@ -1,10 +1,9 @@
 f: {
   system ? builtins.currentSystem,
   pkgs ? import ../.. { inherit system; config = {}; overlays = []; },
-  hydra ? false,
   ...
 } @ args:
 
-with import ../lib/testing-python.nix { inherit system pkgs hydra; };
+with import ../lib/testing-python.nix { inherit system pkgs; };
 
 makeTest (if pkgs.lib.isFunction f then f (args // { inherit pkgs; inherit (pkgs) lib; }) else f)
