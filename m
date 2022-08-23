From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings: add toIntBase function
Date: Tue, 23 Aug 2022 02:45:53 +0000
Message-ID: <187945.patch.d76bb21c3cc4@nixpkgs.nixlore.dev>
In-Reply-To: <187945@nixpkgs.nixlore.dev>
References: <187945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187945/commits/d76bb21c3cc4439f6cabd2fa857bd44bda10ba15
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add function to parse integer strings with different bases.
---
 lib/default.nix    |  1 +
 lib/strings.nix    | 56 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 35 +++++++++++++++++++++++++++++
 3 files changed, 92 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 19316addb8cb..1de04b7c8469 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -369,6 +369,7 @@ let
         fixedWidthString
         fixedWidthNumber
         toInt
+        toIntBase
         toIntBase10
         readPathsFromFile
         fileContents
diff --git a/lib/strings.nix b/lib/strings.nix
index f8b01ec1ebc5..ecd417890150 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -3001,4 +3001,60 @@ rec {
             levenshtein ainfix binfix <= k;
       in
       f;
+
+  /* Parse string as an int with the specified base.
+
+     The base can be from 2 to 16, inclusive.
+
+     Case insensitive. Leading zeroes are allowed. A leading - or + sign is allowed. Base prefixes like 0x are not supported.
+
+     Type: int -> string -> int
+
+     Example:
+       toIntBase 10 "123"
+       => 123
+       toIntBase 16 "beef"
+       => 48879
+       toIntBase 8 "-777"
+       => -511
+       toIntBase 2 "10101010"
+       => 170
+       toIntBase 16 "0xABC"
+       => error: toIntBase: invalid character 'x' in base 16 integer string
+  */
+  toIntBase = base: str:
+    assert lib.assertMsg (base >= 2 && base <= 16) "toIntBase: invalid base: ${toString base}";
+    assert lib.assertMsg (builtins.stringLength str > 0) "toIntBase: empty string";
+    let
+      alphabet = { "0" = 0; "1" = 1; "2" = 2; "3" = 3; "4" = 4; "5" = 5; "6" = 6; "7" = 7; "8" = 8; "9" = 9; "a" = 10; "b" = 11; "c" = 12; "d" = 13; "e" = 14; "f" = 15; };
+
+      # Remove an optional leading -/+. Return a list of digit characters and a -1 or 1 depending on the sign.
+      processSign = str:
+        let list = stringToCharacters str;
+            first = builtins.elemAt list 0;
+        in
+          if first == "-" then { sign = -1; digits = lib.lists.drop 1 list; }
+            else if first == "+" then { sign = 1; digits = lib.lists.drop 1 list; }
+            else { sign = 1; digits = list; };
+
+      result = processSign (toLower str);
+      digits = result.digits;
+      sign = result.sign;
+      numDigits = builtins.length digits;
+      invalidCharErrorMsg = digit: "toIntBase: invalid character '${digit}' in base ${toString base} integer string";
+
+      go = i: n:
+        let
+          digit = builtins.elemAt digits i;
+          add = alphabet."${digit}" or (throw (invalidCharErrorMsg digit));
+        in
+        if i >= numDigits then n
+        else
+          assert lib.assertMsg (add < base) (invalidCharErrorMsg digit);
+          go (i + 1) (n * base + add);
+
+    in
+      assert lib.assertMsg (numDigits > 0) "toIntBase: invalid integer string";
+      sign * go 0 0;
+
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d17231061d69..f245c6524dab 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -109,6 +109,7 @@ let
     toHexString
     fromHexString
     toInt
+    toIntBase
     toIntBase10
     toShellVars
     types
@@ -1570,6 +1571,40 @@ runTests {
     };
   };
 
+  testToIntBase = testAllTrue [
+    ( 0 == toIntBase 10 "0")
+    ( 0 == toIntBase 2 "0")
+    ( 0 == toIntBase 2 "00000000000000")
+    ( 123 == toIntBase 10 "123")
+    ( 123 == toIntBase 10 "0000123")
+    ( -123 == toIntBase 10 "-0000123")
+    ( 123 == toIntBase 8 "173")
+    ( 48879 == toIntBase 16 "BEEF")
+    ( -48879 == toIntBase 16 "-Beef")
+    ( 64206 == toIntBase 16 "+face")
+    ( 4613973002748035588 == toIntBase 2 "100000000001000001000000000000000001000000010100000001000000100")
+    ( -4613973002748035588 == toIntBase 2 "-100000000001000001000000000000000001000000010100000001000000100")
+    ( 9223372036854775807 == toIntBase 16 "7FFFFFFFFFFFFFFF")
+    ( -9223372036854775807 == toIntBase 16 "-7FFFFFFFFFFFFFFF")
+  ];
+
+  testToIntBaseFails = testAllTrue [
+    ( builtins.tryEval (toIntBase 10 "" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 10 " " ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 10 " 1" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 10 "1 " ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 10 "-" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 10 "+" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 10 "- " ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 10 "10beef" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 16 "0xbeef" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 2 "0777" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 1 "0" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 0 "0" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase (-1) "0" ) == { success = false; value = false; } )
+    ( builtins.tryEval (toIntBase 17 "0" ) == { success = false; value = false; } )
+  ];
+
   testHasAttrByPathTrue = {
     expr = hasAttrByPath [ "a" "b" ] {
       a = {
