From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cbqn: always run test suite, but check for failure
Date: Wed, 25 Aug 2021 12:08:58 +0000
Message-ID: <135665.patch.8d6dc9f31d9b@nixpkgs.nixlore.dev>
In-Reply-To: <135665@nixpkgs.nixlore.dev>
References: <135665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135665/commits/8d6dc9f31d9b7551bd58e21a93ba894266b5e052
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This forces nixpkgs to keep in sync with upstream reality
---
 pkgs/development/interpreters/cbqn/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/cbqn/default.nix b/pkgs/development/interpreters/cbqn/default.nix
index 9cab0de04499..0f6e859fe9ed 100644
--- a/pkgs/development/interpreters/cbqn/default.nix
+++ b/pkgs/development/interpreters/cbqn/default.nix
@@ -22,7 +22,7 @@ let
     sha256 = "1zqfa8pzqhgg1n7xs46fjqhqh3njsyrk9b8lbzcl6ka4rrjkx4j5";
   };
 
-  generic = { useBytecode ? false, bqn ? null, fullTestSuite ? true }:
+  generic = { useBytecode ? false, bqn ? null, testSuitePasses ? true }:
     # Either use bytecode, or have bqn specified.
     assert (bqn != null) == !useBytecode;
 
@@ -33,7 +33,7 @@ let
       inherit src;
       patches = lib.optional useBytecode ./generated.patch;
       nativeBuildInputs = [ bqn ];
-      checkInputs = lib.optional fullTestSuite ripgrep;
+      checkInputs = [ ripgrep ];
 
       buildPhase = (if useBytecode then ''
         echo "Copying bytecode from bootstrap"
@@ -56,8 +56,9 @@ let
       checkPhase = ''
         # Implement a very rudimentary smoke test
         echo "'w'+↕4" | ./BQN | grep "wxyz"
-      '' + lib.optionalString fullTestSuite ''
-        ./BQN ${libBQN}/test/this.bqn | rg --passthru "All passed!"
+
+        ./BQN ${libBQN}/test/this.bqn \
+          | rg --passthru ${if testSuitePasses then "'All passed'" else "'\\d+ failed'"}
       '';
 
       meta = with lib; {
@@ -69,7 +70,7 @@ let
       };
     };
 
-  phase1 = generic { useBytecode = true; fullTestSuite = false; };
+  phase1 = generic { useBytecode = true; testSuitePasses = false; };
   phase2 = generic { bqn = phase1; };
   phase3 = generic { bqn = phase2; };
 in
