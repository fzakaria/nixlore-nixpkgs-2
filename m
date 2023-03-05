From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/trivial: add `on`
Date: Sun, 05 Mar 2023 20:46:41 +0000
Message-ID: <219742.patch.c7c71cef8aed@nixpkgs.nixlore.dev>
In-Reply-To: <219742@nixpkgs.nixlore.dev>
References: <219742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219742/commits/c7c71cef8aed3677b11146751eaf4f9b1d586830
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on :: (b -> b -> c) -> (a -> b) -> a -> a -> c
---
 lib/default.nix    |  2 +-
 lib/tests/misc.nix |  5 +++++
 lib/trivial.nix    | 15 +++++++++++++++
 3 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 7948dbd5a1ef..c2df435e68dc 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -67,7 +67,7 @@ let
       hasAttr head isAttrs isBool isInt isList isPath isString length
       lessThan listToAttrs pathExists readFile replaceStrings seq
       stringLength sub substring tail trace;
-    inherit (self.trivial) id const pipe concat or and bitAnd bitOr bitXor
+    inherit (self.trivial) id const on pipe concat or and bitAnd bitOr bitXor
       bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
       info showWarnings nixpkgsVersion version isInOldestRelease
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 07d04f5356c7..f68446127478 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -34,6 +34,11 @@ runTests {
     expected = 2;
   };
 
+  testOn = {
+    expr = on (x: y: x + y) toString 4 2;
+    expected = "42";
+  };
+
   testPipe = {
     expr = pipe 2 [
       (x: x + 2) # 2 + 2 = 4
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 17e83d58b7d7..e6700c4abb15 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -29,6 +29,21 @@ rec {
     # Value to ignore
     y: x;
 
+  /* Apply a binary function to the results of applying a unary function to two arguments
+
+     Type: on :: (b -> b -> c) -> (a -> b) -> a -> a -> c
+     Example:
+       on (x: y: x + y) toString 4 2
+       => "42"
+  */
+  on =
+    # The binary function
+    f:
+    # The unary function
+    g:
+      # The two arguments
+      x: y: f (g x) (g y);
+
   /* Pipes a value through a list of functions, left to right.
 
      Type: pipe :: a -> [<functions>] -> <return type of last function>
