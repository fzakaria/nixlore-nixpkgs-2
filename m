From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.lazyFunction: init
Date: Wed, 28 Sep 2022 13:47:22 +0000
Message-ID: <193336.patch.8cfb5bc99618@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336/commits/8cfb5bc99618be17099c31abc6ca41d4a6fb442d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  2 +-
 lib/trivial.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 0c0e2d5e1021..58fe09182e15 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -71,7 +71,7 @@ let
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
       info showWarnings nixpkgsVersion version isInOldestRelease
       mod compare splitByAndCompare
-      functionArgs setFunctionArgs isFunction toFunction
+      functionArgs setFunctionArgs isFunction toFunction lazyFunction
       toHexString toBaseDigits inPureEvalMode;
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 5d4fad8266bc..eff5db60c6f0 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1,5 +1,9 @@
 { lib }:
 
+let
+  inherit (lib) mapAttrs functionArgs setFunctionArgs;
+in
+
 rec {
 
   ## Simple (higher order) functions
@@ -467,6 +471,29 @@ rec {
     then v
     else k: v;
 
+  /*
+    Make an attribute-set matching function such as `{ a, b }: b` delay
+    its evaluation of the attribute set in the argument.
+
+    This is not compatible with ellipsis patterns, `{ ... }:`. It removes the
+    ability to do `args@{ a, ... }: args.b`, although this limitation should
+    not be relied on.
+
+    Example:
+
+        lib.fix (lib.lazyFunction ({ a, b }: { a = b; b = 1; }))
+  */
+  lazyFunction = f:
+    setFunctionArgs
+      (args:
+        f
+          (mapAttrs
+            (k: _: args.${k})
+            (functionArgs f)
+          )
+      )
+      (functionArgs f) ;
+
   /* Convert the given positive integer to a string of its hexadecimal
      representation. For example:
 
