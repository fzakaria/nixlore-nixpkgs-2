From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.lazyFunction: Improve doc
Date: Tue, 04 Oct 2022 23:04:42 +0000
Message-ID: <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
In-Reply-To: <194514@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514/commits/148c0a25e67887259fba86d886a5c13fbcd4e4e2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index ca38fd153ccc..ac91b24d81ed 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -472,21 +472,30 @@ rec {
     else k: v;
 
   /*
-    Make a function lazy in its arguments.
+    Make a function lazy in its argument.
 
-    Normally when you call a function like `{ a, b }: { r = foo a b; }`,
+    Normally when you call a function `f` like `{ a, b }: { r = foo a b; }`,
     the attribute names of the argument must be evaluated before the evaluator
     can return a the (partially evaluated) function body (`{ r = ...; }`).
 
-    `lazyFunction` uses reflection on the passed in function and it only works
-    for functions defined with a "set pattern".
+    `lazyFunction` wraps this kind of function in such a way that this strict
+    behavior is cancelled out. With the example `f` above, `lazyFunction f` returns
+    `arg: f { a = arg.a; b = arg.b; }`.
 
-    It makes a function like `{ a, b }: { r = foo a b; }` behave like
-    `args: { r = foo args.a args.b; }`.
+    You can see that this wrapper function always satisfies `f`'s parameter
+    attributes `a` and `b`, but the expressions for them may still fail later.
+    For example `arg` may not contain an attribute `a`, or not even be an
+    attribute set.
+
+    Limitations:
+
+    `lazyFunction` only works for functions that are either defined using the
+    "set pattern" Nix syntax, or returned from `lib` functions that preserve
+    function argument metadata
 
     It is not compatible with ellipsis patterns, `{ ... }:`, because only the
     explicitly declared parameters are passed through. For example, the
-    following will not work: `lazyFunction(args@{ a, ... }: args.b)`;
+    following will not work: `lazyFunction(arg@{ a, ... }: arg.b)`;
     even if the caller provides `b`.
 
     It also removes the checks against unexpected arguments.
@@ -497,10 +506,10 @@ rec {
   */
   lazyFunction = f:
     setFunctionArgs
-      (args:
+      (arg:
         f
           (mapAttrs
-            (k: _: args.${k})
+            (k: _: arg.${k})
             (functionArgs f)
           )
       )
