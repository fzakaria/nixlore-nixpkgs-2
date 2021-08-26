From: "polykernel" <81340136+polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Thu, 26 Aug 2021 23:23:32 +0000
Message-ID: <135840.patch.d8b41b91cbe6@nixpkgs.nixlore.dev>
In-Reply-To: <135840@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840/commits/d8b41b91cbe6ac47d0cb7b8ac0100a225b3f2c36
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pipe: Reduce arguments of pipe away as it is applied in order
  to builtins.foldl'. Inline definition of reverseApply as
  it forces a thunk allocation without any benefits.
- showWarnings: Use builtins.foldl' instead of foldr as builtins.trace
  already enforce strictness. This should be optimal even
  though two extra envs are allocated to flip arguments
  for warn, as builtins.foldl' is iterative underneath.
- toHexString: Index elements in a preallocated lookup table
  as opposed to indexing an attribute set. Attribute identifiers
  can not be raw numbers, so toString must be used which harm performance
  as a single character string must be allocated for each element in
  the base digits array. elemAt avoids the conversion from int to
  string.
---
 lib/trivial.nix | 23 ++++-------------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 7956ba4bde6f..76fde4459cb2 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -58,9 +58,7 @@ rec {
      of the next function, and the last function returns the
      final value.
   */
-  pipe = val: functions:
-    let reverseApply = x: f: f x;
-    in builtins.foldl' reverseApply val functions;
+  pipe = builtins.foldl' (x: f: f x);
   /* note please don’t add a function like `compose = flip pipe`.
      This would confuse users, because the order of the functions
      in the list is not clear. With pipe, it’s obvious that it
@@ -308,7 +306,7 @@ rec {
 
   info = msg: builtins.trace "INFO: ${msg}";
 
-  showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
+  showWarnings = warnings: res: builtins.foldl' warn res warnings;
 
   ## Function annotations
 
@@ -355,21 +353,8 @@ rec {
      toHexString 250 => "FA"
   */
   toHexString = i:
-    let
-      toHexDigit = d:
-        if d < 10
-        then toString d
-        else
-          {
-            "10" = "A";
-            "11" = "B";
-            "12" = "C";
-            "13" = "D";
-            "14" = "E";
-            "15" = "F";
-          }.${toString d};
-    in
-      lib.concatMapStrings toHexDigit (toBaseDigits 16 i);
+    lib.concatMapStrings
+      (builtins.elemAt [ "0" "1" "2" "3" "4" "5" "6" "7" "8" "9" "A" "B" "C" "D" "E" "F" ]) (toBaseDigits 16 i);
 
   /* `toBaseDigits base i` converts the positive integer i to a list of its
      digits in the given base. For example:
