From: "Alex Ameen" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib: add apply and callWith
Date: Sat, 17 Dec 2022 22:02:28 +0000
Message-ID: <206619.patch.512329a10609@nixpkgs.nixlore.dev>
In-Reply-To: <206619@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619/commits/512329a1060987e6dd6d56cfc64f6664f145ab9c
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 28 ++++++++++++++++++++++++++++
 lib/default.nix       |  2 +-
 lib/tests/misc.nix    | 11 +++++++++++
 3 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index bd7ee3c83b8c..7f3e58a11765 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -296,4 +296,32 @@ rec {
       };
     in self;
 
+
+
+  /* Apply a function to an attrset or potential args, automatically filtering
+     the set to those the function can accept.
+     NOTE: This is strictly meant to be used with functions that accept attrsets
+     as their argument, and is best suited for use with `setFunctionArgs'.
+
+     nix-repl> lib.apply ( { x, y }: x + y ) { x = 1; y = 2; z = -1; }
+     3
+  */
+  apply = x: args: let
+    f = if lib.isFunction x then x else import x;
+  in f ( builtins.intersectAttrs ( lib.functionArgs f ) args );
+
+
+  /* Non-overridable form of `callPackageWith'.
+     In the example below, the "thunk" attr `z' is ignored, `y' uses the "thunk"
+     value, and the "thunk" `x' is ignored in favor of the explicit `x = 3'.
+
+     nix-repl> thunk = lib.callWith { x = 1; y = 2; z = -1; } ( { x, y }: x + y )
+     nix-repl> thunk { x = 3; }
+     5
+  */
+  callWith = auto: x: let
+    f = if lib.isFunction x then x else import x;
+  in args:
+     f ( ( builtins.intersectAttrs ( lib.functionArgs f ) auto ) // args );
+
 }
diff --git a/lib/default.nix b/lib/default.nix
index 68e5b8dea1eb..41e40c885ac1 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -109,7 +109,7 @@ let
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (self.customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
-      makeScope makeScopeWithSplicing;
+      makeScope makeScopeWithSplicing apply callWith;
     inherit (self.derivations) lazyDerivation;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index c719fcf5d4fa..38d3e511f4cf 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1419,4 +1419,15 @@ runTests {
     expr = (with types; either int (listOf (either bool str))).description;
     expected = "signed integer or list of (boolean or string)";
   };
+
+  testApply = {
+    expr = apply ( { x, y }: x + y ) { x = 1; y = 2; z = -1; };
+    expected = 3;
+  };
+
+  testCallWith = {
+    expr = callWith { x = 1; y = 2; z = -1; } ( { x, y }: x + y ) { x = 3; };
+    expected = 5;
+  };
+
 }
