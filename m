From: "Alex Ameen" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] * lib: apply/callWith review
Date: Sat, 17 Dec 2022 22:02:29 +0000
Message-ID: <206619.patch.0e168fc56172@nixpkgs.nixlore.dev>
In-Reply-To: <206619@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619/commits/0e168fc561724c153f125cc3aae523a260dbcf28
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* apply: rename to applyArgs.

* callWith: change references to "thunk" to "auto args".
---
 lib/customisation.nix | 25 ++++++++++++-------------
 lib/default.nix       |  2 +-
 lib/tests/misc.nix    | 24 +++++++++++++++++++++---
 3 files changed, 34 insertions(+), 17 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 7f3e58a11765..1858617f60e6 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -298,30 +298,29 @@ rec {
 
 
 
-  /* Apply a function to an attrset or potential args, automatically filtering
+  /* Apply a function to an attrset of potential args, automatically filtering
      the set to those the function can accept.
      NOTE: This is strictly meant to be used with functions that accept attrsets
      as their argument, and is best suited for use with `setFunctionArgs'.
 
-     nix-repl> lib.apply ( { x, y }: x + y ) { x = 1; y = 2; z = -1; }
+     nix-repl> lib.applyArgs ( { x, y }: x + y ) { x = 1; y = 2; z = -1; }
      3
   */
-  apply = x: args: let
-    f = if lib.isFunction x then x else import x;
-  in f ( builtins.intersectAttrs ( lib.functionArgs f ) args );
+  applyArgs = f: args: let
+    fn = if lib.isFunction f then f else import f;
+  in fn ( builtins.intersectAttrs ( lib.functionArgs fn ) args );
 
 
   /* Non-overridable form of `callPackageWith'.
-     In the example below, the "thunk" attr `z' is ignored, `y' uses the "thunk"
-     value, and the "thunk" `x' is ignored in favor of the explicit `x = 3'.
+     Applying matching args from `auto' and unconditionallly applying `args' to
+     function/file `f'.
 
-     nix-repl> thunk = lib.callWith { x = 1; y = 2; z = -1; } ( { x, y }: x + y )
-     nix-repl> thunk { x = 3; }
+     nix-repl> f = lib.callWith { x = 1; y = 2; z = -1; } ( { x, y }: x + y )
+     nix-repl> f { x = 3; }
      5
   */
-  callWith = auto: x: let
-    f = if lib.isFunction x then x else import x;
-  in args:
-     f ( ( builtins.intersectAttrs ( lib.functionArgs f ) auto ) // args );
+  callWith = auto: f: args: let
+    fn = if lib.isFunction f then f else import f;
+  in fn ( ( builtins.intersectAttrs ( lib.functionArgs fn ) auto ) // args );
 
 }
diff --git a/lib/default.nix b/lib/default.nix
index 41e40c885ac1..beace5d639cb 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -109,7 +109,7 @@ let
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (self.customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
-      makeScope makeScopeWithSplicing apply callWith;
+      makeScope makeScopeWithSplicing applyArgs callWith;
     inherit (self.derivations) lazyDerivation;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 38d3e511f4cf..90818ca785a6 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1420,14 +1420,32 @@ runTests {
     expected = "signed integer or list of (boolean or string)";
   };
 
-  testApply = {
-    expr = apply ( { x, y }: x + y ) { x = 1; y = 2; z = -1; };
+  testApplyArgsFormal = {
+    expr = applyArgs ( { x, y }: x + y ) { x = 1; y = 2; z = -1; };
     expected = 3;
   };
 
-  testCallWith = {
+  testApplyArgsInformal = {
+    expr = applyArgs ( args: ( args.x or 1 ) + ( args.y or 2 ) ) {
+      x = 3;
+      y = 4;
+      z = -1;
+    };
+    expected = 3;
+  };
+
+  testCallWithFormal = {
     expr = callWith { x = 1; y = 2; z = -1; } ( { x, y }: x + y ) { x = 3; };
     expected = 5;
   };
 
+  testCallWithInformal = {
+    expr = callWith { x = 1; y = 2; z = -1; } ( args: args.x + args.y ) {
+      x = 3;
+      y = 4;
+      z = -1;
+    };
+    expected = 7;
+  };
+
 }
