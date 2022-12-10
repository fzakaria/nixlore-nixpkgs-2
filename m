From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump minver.nix to 2.8
Date: Sat, 10 Dec 2022 07:58:01 +0000
Message-ID: <203361.c1345177820@nixpkgs.nixlore.dev>
In-Reply-To: <203361@nixpkgs.nixlore.dev>
References: <203361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203361#issuecomment-1345177820
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build
$ ./result/bin/nix __dump-builtins | jq 'keys' > builtins-2.13
$ gco 2.8.0
$ nix build
$ ./result/bin/nix __dump-builtins | jq 'keys' > builtins-2.8
$ diff builtins-2.8 builtins-2.13
11a12
>   "break",
85a87
>   "traceVerbose",
```
yep they're all there, only some new unused in nixpkgs ones
```diff
diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 511d619a1dc..7fa45e1192d 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -255,7 +255,7 @@ rec {
      Type:
        attrValues :: AttrSet -> [Any]
   */
-  attrValues = builtins.attrValues or (attrs: attrVals (attrNames attrs) attrs);
+  inherit (builtins) attrValues;
 
 
   /* Given a set of attribute names, return the set of the corresponding
@@ -648,8 +648,7 @@ rec {
      Type:
      zipAttrsWith :: (String -> [ Any ] -> Any) -> [ AttrSet ] -> AttrSet
   */
-  zipAttrsWith =
-    builtins.zipAttrsWith or (f: sets: zipAttrsWithNames (concatMap attrNames sets) f sets);
+  inherit (builtins) zipAttrsWith;
 
 
   /* Merge sets of attributes and combine each attribute value in to a list.
diff --git a/lib/generators.nix b/lib/generators.nix
index c0fe69389e0..4901ee0ae7f 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -349,7 +349,6 @@ rec {
 
   # PLIST handling
   toPlist = {}: v: let
-    isFloat = builtins.isFloat or (x: false);
     expr = ind: x:  with builtins;
       if x == null  then "" else
       if isBool x   then bool ind x else
diff --git a/lib/lists.nix b/lib/lists.nix
index 602b13cf69c..24b71ea8aa2 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -124,7 +124,7 @@ rec {
        concatMap (x: [x] ++ ["z"]) ["a" "b"]
        => [ "a" "z" "b" "z" ]
   */
-  concatMap = builtins.concatMap or (f: list: concatLists (map f list));
+  inherit (builtins) concatMap;
 
   /* Flatten the argument into a single list; that is, nested lists are
      spliced into the top-level lists.
@@ -212,7 +212,7 @@ rec {
        any isString [ 1 { } ]
        => false
   */
-  any = builtins.any or (pred: foldr (x: y: if pred x then true else y) false);
+  inherit (builtins) any;
 
   /* Return true if function `pred` returns true for all elements of
      `list`.
@@ -225,7 +225,7 @@ rec {
        all (x: x < 3) [ 1 2 3 ]
        => false
   */
-  all = builtins.all or (pred: foldr (x: y: if pred x then y else false) true);
+  inherit (builtins) all;
 
   /* Count how many elements of `list` match the supplied predicate
      function.
@@ -312,12 +312,7 @@ rec {
        partition (x: x > 2) [ 5 1 2 3 4 ]
        => { right = [ 5 3 4 ]; wrong = [ 1 2 ]; }
   */
-  partition = builtins.partition or (pred:
-    foldr (h: t:
-      if pred h
-      then { right = [h] ++ t.right; wrong = t.wrong; }
-      else { right = t.right; wrong = [h] ++ t.wrong; }
-    ) { right = []; wrong = []; });
+  inherit (builtins) partition;
 
   /* Splits the elements of a list into many lists, using the return value of a predicate.
      Predicate should return a string which becomes keys of attrset `groupBy' returns.
@@ -343,13 +338,7 @@ rec {
   */
   groupBy' = op: nul: pred: lst: mapAttrs (name: foldl op nul) (groupBy pred lst);
 
-  groupBy = builtins.groupBy or (
-    pred: foldl' (r: e:
-       let
-         key = pred e;
-       in
-         r // { ${key} = (r.${key} or []) ++ [e]; }
-    ) {});
+  inherit (builtins) groupBy;
 
   /* Merges two lists of the same size together. If the sizes aren't the same
      the merging stops at the shortest. How both lists are merged is defined
@@ -480,22 +469,7 @@ rec {
        sort (a: b: a < b) [ 5 3 7 ]
        => [ 3 5 7 ]
   */
-  sort = builtins.sort or (
-    strictLess: list:
-    let
-      len = length list;
-      first = head list;
-      pivot' = n: acc@{ left, right }: let el = elemAt list n; next = pivot' (n + 1); in
-        if n == len
-          then acc
-        else if strictLess first el
-          then next { inherit left; right = [ el ] ++ right; }
-        else
-          next { left = [ el ] ++ left; inherit right; };
-      pivot = pivot' 1 { left = []; right = []; };
-    in
-      if len < 2 then list
-      else (sort strictLess pivot.left) ++  [ first ] ++  (sort strictLess pivot.right));
+  inherit (builtins) sort;
 
   /* Compare two lists element-by-element.
 
diff --git a/lib/sources.nix b/lib/sources.nix
index 3ad7dc63355..2b20958c69f 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -234,7 +234,7 @@ let
            else { error = "Not a .git directory: " + toString path; };
     in readCommitFromFile "HEAD";
 
-  pathHasContext = builtins.hasContext or (lib.hasPrefix storeDir);
+  pathHasContext = builtins.hasContext;
 
   canCleanSource = src: src ? _isLibCleanSourceWith || !(pathHasContext (toString src));
 
diff --git a/lib/strings.nix b/lib/strings.nix
index 9a4f29380d0..9ba51288f51 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -89,8 +89,7 @@ rec {
         concatStringsSep "/" ["usr" "local" "bin"]
         => "usr/local/bin"
   */
-  concatStringsSep = builtins.concatStringsSep or (separator: list:
-    lib.foldl' (x: y: x + y) "" (intersperse separator list));
+  inherit (builtins) concatStringsSep;
 
   /* Maps a function over a list of strings and then concatenates the
      result with the specified separator interspersed between
@@ -472,18 +471,7 @@ rec {
     ["&quot;" "&apos;" "&lt;" "&gt;" "&amp;"];
 
   # Obsolete - use replaceStrings instead.
-  replaceChars = builtins.replaceStrings or (
-    del: new: s:
-    let
-      substList = lib.zipLists del new;
-      subst = c:
-        let found = lib.findFirst (sub: sub.fst == c) null substList; in
-        if found == null then
-          c
-        else
-          found.snd;
-    in
-      stringAsChars subst s);
+  replaceChars = lib.warn "replaceChars is a deprecated alias of replaceStrings, replace usages of it with replaceStrings." builtins.replaceStrings;
 
   # Case conversion utilities.
   lowerChars = stringToCharacters "abcdefghijklmnopqrstuvwxyz";
diff --git a/lib/versions.nix b/lib/versions.nix
index 0e9d81ac78b..f1b21f06c07 100644
--- a/lib/versions.nix
+++ b/lib/versions.nix
@@ -9,7 +9,7 @@ rec {
        splitVersion "1.2.3"
        => ["1" "2" "3"]
   */
-  splitVersion = builtins.splitVersion or (lib.splitString ".");
+  inherit (builtins) splitVersion;
 
   /* Get the major version string from a string.
 
```
