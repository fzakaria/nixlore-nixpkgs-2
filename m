From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib/options: Switch showDefs to new toPretty features
Date: Fri, 25 Sep 2020 14:31:56 +0000
Message-ID: <98761.patch.aec868f56262@nixpkgs.nixlore.dev>
In-Reply-To: <98761@nixpkgs.nixlore.dev>
References: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761/commits/aec868f562623077b35b09f467aa9d4e500b844e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 5b7482c80937..dcca22f2542d 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -216,19 +216,24 @@ rec {
 
   showDefs = defs: concatMapStrings (def:
     let
-      # Pretty print the value for display, if successful
-      prettyEval = builtins.tryEval (lib.generators.toPretty {} def.value);
-      # Split it into its lines
-      lines = filter (v: ! isList v) (builtins.split "\n" prettyEval.value);
-      # Only display the first 5 lines, and indent them for better visibility
-      value = concatStringsSep "\n    " (take 5 lines ++ optional (length lines > 5) "...");
-      result =
-        # Don't print any value if evaluating the value strictly fails
-        if ! prettyEval.success then ""
-        # Put it on a new line if it consists of multiple
-        else if length lines > 1 then ":\n    " + value
-        else ": " + value;
-    in "\n- In `${def.file}'${result}"
+      pretty = lib.generators.toPretty {
+        initialState = { result = null; count = 0; };
+        nextState = line: { result, count }:
+          if count == 0 then {
+            result = line;
+            count = count + 1;
+          } else if count == 1 then {
+            result = "\n    " + result + "\n    " + line;
+            count = count + 1;
+          } else if count < 5 then {
+            result = result + "\n    " + line;
+            count = count + 1;
+          } else {
+            return = null;
+            result = result + "\n    ...";
+          };
+      } def.value;
+    in "\n- In `${def.file}': " + pretty.result
   ) defs;
 
   unknownModule = "<unknown-file>";
