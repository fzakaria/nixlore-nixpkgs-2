From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.lazyFunction: init
Date: Tue, 04 Oct 2022 23:04:41 +0000
Message-ID: <194514.patch.d0e5b4e36854@nixpkgs.nixlore.dev>
In-Reply-To: <194514@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514/commits/d0e5b4e3685400f102b1c8a3411ddef1e9b8a536
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 13 +++++++++++++
 lib/trivial.nix    | 39 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 53 insertions(+), 1 deletion(-)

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
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 74020bc7c8e5..8691d7a3eee7 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -141,6 +141,19 @@ runTests {
     expected = { x = false; };
   };
 
+  testLazyFunction1 = {
+    expr = fix (lazyFunction ({ a, b, d }: { a = b; b = 1; c = 2; }));
+    expected = { a = 1; b = 1; c = 2; };
+  };
+
+  testLazyFunctionNeedsDocumentationUpdate = {
+    expr = fix (lazyFunction (args@{ a, ... }: { a = "a"; b = args?b; }));
+    # if b is true, change this test case, but also update the documentation
+    # to say that it is now supported, and which Nix implementations support it
+    # (if relevant).
+    expected = { a = "a"; b = false; };
+  };
+
 # STRINGS
 
   testConcatMapStrings = {
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 5d4fad8266bc..ca38fd153ccc 100644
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
@@ -467,6 +471,41 @@ rec {
     then v
     else k: v;
 
+  /*
+    Make a function lazy in its arguments.
+
+    Normally when you call a function like `{ a, b }: { r = foo a b; }`,
+    the attribute names of the argument must be evaluated before the evaluator
+    can return a the (partially evaluated) function body (`{ r = ...; }`).
+
+    `lazyFunction` uses reflection on the passed in function and it only works
+    for functions defined with a "set pattern".
+
+    It makes a function like `{ a, b }: { r = foo a b; }` behave like
+    `args: { r = foo args.a args.b; }`.
+
+    It is not compatible with ellipsis patterns, `{ ... }:`, because only the
+    explicitly declared parameters are passed through. For example, the
+    following will not work: `lazyFunction(args@{ a, ... }: args.b)`;
+    even if the caller provides `b`.
+
+    It also removes the checks against unexpected arguments.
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
 
