From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Revert "Revert "lib/modules: Issue type deprecation warnings recursively""
Date: Fri, 11 Aug 2023 00:55:50 +0000
Message-ID: <248444.patch.93b901bb992a@nixpkgs.nixlore.dev>
In-Reply-To: <248444@nixpkgs.nixlore.dev>
References: <248444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248444/commits/93b901bb992a70033223ce6cd55fd3cd4693b59c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a36e6760e9be0ec260b637a06d751d39e2a78e4e.

There was one report saying that this broke a configuration, but I
cannot reproduce this:
https://github.com/NixOS/nixpkgs/pull/99132#issuecomment-832837724

We should give this another go
---
 lib/modules.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 4966619f6630..d87f3e6363e1 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -6,6 +6,7 @@ let
     any
     attrByPath
     attrNames
+    attrValues
     catAttrs
     concatLists
     concatMap
@@ -760,11 +761,20 @@ let
       # yield a value computed from the definitions
       value = if opt ? apply then opt.apply res.mergedValue else res.mergedValue;
 
-      warnDeprecation =
-        warnIf (opt.type.deprecationMessage != null)
-          "The type `types.${opt.type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}";
+      # Issue deprecation warnings recursively over all nested types of the
+      # given type. But don't recurse if a type with the same name was already
+      # visited before in order to prevent infinite recursion. So this only
+      # warns once per type name.
+      # Returns the new set of visited type names
+      recursiveWarn = visited: type:
+        let
+          maybeWarn = warnIf (type.deprecationMessage != null)
+            "The type `types.${type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${type.deprecationMessage}";
+        in
+          if visited ? ${type.name} then visited
+          else foldl' recursiveWarn (maybeWarn visited // { ${type.name} = null; }) (attrValues type.nestedTypes);
 
-    in warnDeprecation opt //
+    in builtins.seq (recursiveWarn {} opt.type) opt //
       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
         inherit (res.defsFinal') highestPrio;
         definitions = map (def: def.value) res.defsFinal;
