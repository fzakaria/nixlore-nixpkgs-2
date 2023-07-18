From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.trivial: add `orElse`
Date: Tue, 18 Jul 2023 21:30:52 +0000
Message-ID: <244222.patch.37874c171d27@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222/commits/37874c171d270e02f79776a7143be988ecf45857
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |  8 ++++----
 lib/tests/misc.nix | 10 ++++++++++
 lib/trivial.nix    | 17 +++++++++++++++++
 3 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 73b8ad871544..9de5ebbac85c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -68,10 +68,10 @@ let
       lessThan listToAttrs pathExists readFile replaceStrings seq
       stringLength sub substring tail trace;
     inherit (self.trivial) id const pipe concat or and bitAnd bitOr bitXor
-      bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
-      importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
-      info showWarnings nixpkgsVersion version isInOldestRelease
-      mod compare splitByAndCompare
+      bitNot boolToString mergeAttrs flip orElse mapNullable inNixShell isFloat
+      min max importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot
+      checkListOfEnum info showWarnings nixpkgsVersion version
+      isInOldestRelease mod compare splitByAndCompare
       functionArgs setFunctionArgs isFunction toFunction
       toHexString toBaseDigits inPureEvalMode;
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 99c26d9d60cc..279c4fe5fc32 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -146,6 +146,16 @@ runTests {
     expected = { x = false; };
   };
 
+  testOrElseNull = {
+    expr = orElse 1 null;
+    expected = 1;
+  };
+
+  testOrElseValue = {
+    expr = orElse 1 2;
+    expected = 2;
+  };
+
   testMapNullableNull = {
     expr = mapNullable (x: x + 1) null;
     expected = null;
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 34c100959e6f..063084def473 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -137,6 +137,23 @@ rec {
   */
   flip = f: a: b: f b a;
 
+  /* Returns the value if present, otherwise return the provided
+     default.
+
+    Type: orElse :: a -> b -> either a b
+
+    Example:
+      orElse 1 null
+      => 1
+      orElse 1 2
+      => 2
+  */
+  orElse =
+    # Argument to return if `b` is null
+    a:
+    # Argument to return if it is not null
+    b: if b == null then a else b;
+
   /* Apply function if the supplied argument is non-null.
 
      Example:
