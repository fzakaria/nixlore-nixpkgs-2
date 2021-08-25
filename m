From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cbqn: format with nixfmt
Date: Wed, 25 Aug 2021 12:09:00 +0000
Message-ID: <135665.patch.7ba64f592c12@nixpkgs.nixlore.dev>
In-Reply-To: <135665@nixpkgs.nixlore.dev>
References: <135665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135665/commits/7ba64f592c12ddac3b2839ed5a34d394d2958483
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/cbqn/default.nix | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/cbqn/default.nix b/pkgs/development/interpreters/cbqn/default.nix
index f4a8a22499c3..5ef605ea6de3 100644
--- a/pkgs/development/interpreters/cbqn/default.nix
+++ b/pkgs/development/interpreters/cbqn/default.nix
@@ -1,17 +1,18 @@
 let
   # Allow the entire bootstrap sequence to be overridden
   # if bootstrap == null, we just use the given bytecode and call it a day.
-  usingBytecode = generic: generic {
-    useBytecode = true;
-    testSuitePasses = false;
-  };
-  bootstrapProcess = generic: let
-    phase1 = usingBytecode generic;
-    phase2 = generic { bqn = phase1; };
-    phase3 = generic { bqn = phase2; };
-  in phase3;
-in
-{ stdenv, lib, fetchFromGitHub, bootstrap ? bootstrapProcess, ripgrep }:
+  usingBytecode = generic:
+    generic {
+      useBytecode = true;
+      testSuitePasses = false;
+    };
+  bootstrapProcess = generic:
+    let
+      phase1 = usingBytecode generic;
+      phase2 = generic { bqn = phase1; };
+      phase3 = generic { bqn = phase2; };
+    in phase3;
+in { stdenv, lib, fetchFromGitHub, bootstrap ? bootstrapProcess, ripgrep }:
 
 let
   libBQN = fetchFromGitHub {
@@ -71,7 +72,9 @@ let
         echo "'w'+↕4" | ./BQN | grep "wxyz"
 
         ./BQN ${libBQN}/test/this.bqn \
-          | rg --passthru ${if testSuitePasses then "'All passed'" else "'\\d+ failed'"}
+          | rg --passthru ${
+            if testSuitePasses then "'All passed'" else "'\\d+ failed'"
+          }
       '';
 
       meta = with lib; {
@@ -82,5 +85,4 @@ let
         homepage = "https://mlochbaum.github.io/BQN/";
       };
     };
-in
-  if bootstrap != null then bootstrap generic else usingBytecode generic
+in if bootstrap != null then bootstrap generic else usingBytecode generic
