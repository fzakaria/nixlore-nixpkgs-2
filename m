From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Streaming toPretty
Date: Fri, 25 Sep 2020 14:31:51 +0000
Message-ID: <98761.patch.8b6976c6a704@nixpkgs.nixlore.dev>
In-Reply-To: <98761@nixpkgs.nixlore.dev>
References: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761/commits/8b6976c6a704faaf242e872e6302df1574beeeef
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 185 +++++++++++++++++++++++++++++++--------------
 1 file changed, 127 insertions(+), 58 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 501a23599f45..a00ac58d9367 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -195,67 +195,136 @@ rec {
     */
   toYAML = {}@args: toJSON args;
 
-
   /* Pretty print a value, akin to `builtins.trace`.
     * Should probably be a builtin as well.
     */
-  toPretty = {
-    /* If this option is true, attrsets like { __pretty = fn; val = …; }
-       will use fn to convert val to a pretty printed representation.
-       (This means fn is type Val -> String.) */
-    allowPrettyValues ? false,
-    /* If this option is true, the output is indented with newlines for attribute sets and lists */
-    multiline ? true
-  }@args: let
-    go = indent: v: with builtins;
-    let     isPath   = v: typeOf v == "path";
-            introSpace = if multiline then "\n${indent}  " else " ";
-            outroSpace = if multiline then "\n${indent}" else " ";
-    in if   isInt      v then toString v
-    else if isFloat    v then "~${toString v}"
-    else if isString   v then
-      let
-        # Separate a string into its lines
-        newlineSplits = filter (v: ! isList v) (builtins.split "\n" v);
-        # For a '' string terminated by a \n, which happens when the closing '' is on a new line
-        multilineResult = "''" + introSpace + concatStringsSep introSpace (lib.init newlineSplits) + outroSpace + "''";
-        # For a '' string not terminated by a \n, which happens when the closing '' is not on a new line
-        multilineResult' = "''" + introSpace + concatStringsSep introSpace newlineSplits + "''";
-        # For single lines, replace all newlines with their escaped representation
-        singlelineResult = "\"" + libStr.escape [ "\"" ] (concatStringsSep "\\n" newlineSplits) + "\"";
-      in if multiline && length newlineSplits > 1 then
-        if lib.last newlineSplits == "" then multilineResult else multilineResult'
-      else singlelineResult
-    else if true  ==   v then "true"
-    else if false ==   v then "false"
-    else if null  ==   v then "null"
-    else if isPath     v then toString v
-    else if isList     v then
-      if v == [] then "[ ]"
-      else "[" + introSpace
-        + libStr.concatMapStringsSep introSpace (go (indent + "  ")) v
-        + outroSpace + "]"
-    else if isFunction v then
-      let fna = lib.functionArgs v;
-          showFnas = concatStringsSep ", " (libAttr.mapAttrsToList
-                       (name: hasDefVal: if hasDefVal then name + "?" else name)
-                       fna);
-      in if fna == {}    then "<function>"
-                         else "<function, args: {${showFnas}}>"
-    else if isAttrs    v then
-      # apply pretty values if allowed
-      if attrNames v == [ "__pretty" "val" ] && allowPrettyValues
-         then v.__pretty v.val
-      else if v == {} then "{ }"
-      else if v ? type && v.type == "derivation" then
-        "<derivation ${v.drvPath}>"
-      else "{" + introSpace
-          + libStr.concatStringsSep introSpace (libAttr.mapAttrsToList
-              (name: value:
-                "${libStr.escapeNixIdentifier name} = ${go (indent + "  ") value};") v)
-        + outroSpace + "}"
-    else abort "generators.toPretty: should never happen (v = ${v})";
-  in go "";
+  toPretty =
+    { # The maximum depth of recursion into attribute sets and lists. No limit if null
+      recursionLimit ? null
+      # The state transition function to be called for every resulting line. It takes two arguments:
+      # - line: A string, this is the line that was generated and should be processed
+      # - state: The state as returned by the previous invocation of this function
+      #          (from the previous line, or initialState for invocation)
+      #
+      # The function should then return the new state, incorporating the given
+      # line into it. The function may also abort printing by returning an
+      # attribute set with a `return` attribute.
+      #
+      # The result of the toPretty call will be the state returned by the last
+      # call to this transition function
+      #
+      # Examples:
+      # - tracing lines:
+      #     nextState = builtins.trace;
+      # - tracing only 10 lines:
+      #     nextState = line: left:
+      #       if left == 0 then { return = null; }
+      #       else builtins.trace line (left - 1)
+      #     initialState = 10
+      # - collecting a list of lines:
+      #     nextState = line: list: list ++ [ line ]
+      #     initialState = []
+    , nextState ? line: state: if state == null then line else state + "\n" + line
+      # The initial state for the transition function
+    , initialState ? null
+    }: let
+
+      yield = line: state:
+        if state ? return then state
+        else nextState line state;
+
+      go = buildup: state: depth: value: let
+
+        indent = lib.concatStrings (lib.genList (_: "  ") depth);
+        canRecurse = recursionLimit == null || depth < recursionLimit;
+        printLiteral = lit: { buildup = buildup + lit; inherit state; };
+
+        # FIXME: Handle escaping better
+        printStr = str: let
+          # Separate a string into its lines
+          newlineSplits = lib.filter (r: ! lib.isList r) (builtins.split "\n" str);
+
+          multilineResult = {
+            state =
+              builtins.foldl' (acc: el:
+                yield (indent + "  " + el) acc
+              ) (yield (buildup + "''") state) (lib.init newlineSplits);
+            buildup =
+              if lib.last newlineSplits == ""
+              then "${indent}''"
+              else "${indent}  ${lib.last newlineSplits}''";
+          };
+          singlelineResult = printLiteral ("\"" + libStr.escape [ "\"" ] str + "\"");
+        in if lib.length newlineSplits > 1 then multilineResult else singlelineResult;
+
+        printList = list:
+          if list == [] then printLiteral "[ ]"
+          else if ! canRecurse then
+            if lib.length list == 1 then printLiteral "[ <1 element> ]"
+            else printLiteral ("[ <" + toString (lib.length list) + " elements> ]")
+          else {
+            state = builtins.foldl' (acc: el:
+                let start = go "${indent}  " acc (depth + 1) el;
+                in yield start.buildup start.state
+              ) (yield (buildup + "[") state) list;
+            buildup = "${indent}]";
+          };
+
+        printAttrs = attrs:
+          if attrs == {} then printLiteral "{ }"
+          else if ! canRecurse then
+            if lib.length (lib.attrNames attrs) == 1 then printLiteral "{ <1 attribute> }"
+            else printLiteral ("{ <" + toString (lib.length (lib.attrNames attrs)) + " attributes> }")
+          else {
+            state = builtins.foldl' (acc: el:
+                let start = go "${indent}  ${libStr.escapeNixIdentifier el} = " acc (depth + 1) attrs.${el};
+                in yield (start.buildup + ";") start.state
+              ) (yield (buildup + "{") state) (builtins.attrNames attrs);
+            buildup = "${indent}}";
+          };
+
+        printFun = args:
+          let
+            # Move non-default arguments to the front
+            argSort = a: b: if args.${a} == args.${b} then a < b else args.${b};
+            sortedArgs = lib.sort argSort (lib.attrNames args);
+            singleArg = name: if args.${name} then name + "?" else name;
+            allArgs = lib.concatStringsSep ", " (map singleArg sortedArgs);
+            result = if args == {} then "<function>" else "<function, args: {${allArgs}}>";
+          in printLiteral result;
+
+        eval = value: cont:
+          let result = builtins.tryEval value; in
+          if result.success then cont result.value
+          else printLiteral "<failure>";
+
+        result = eval (builtins.typeOf value) (type: {
+          null = printLiteral "null";
+          bool = printLiteral (if value then "true" else "false");
+          int = printLiteral (toString value);
+          float = printLiteral "~${toString value}";
+          path = printLiteral (toString value);
+          string = printStr value;
+          lambda = printFun (builtins.functionArgs value);
+          list = printList value;
+          set =
+            eval (value ? type && value.type == "derivation") (isDrv:
+            if isDrv then eval "<derivation ${value.drvPath}>" printLiteral
+
+            else eval (value ? __functor) (isFunctor:
+            if isFunctor then eval (value.__functionArgs or {}) printFun
+
+            else eval (value ? __toString || value ? outPath) (isStringCoercible:
+            if isStringCoercible then eval (toString value) printStr
+
+            else printAttrs value)));
+        }.${type} or (throw "Type not implemented: ${type}"));
+
+      in if state ? return then { inherit buildup state; } else result;
+
+    in v:
+      let res = go "" initialState 0 v;
+      in yield res.buildup res.state;
 
   # PLIST handling
   toPlist = {}: v: let
