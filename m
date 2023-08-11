From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] More solid recursive type deprecation
Date: Fri, 11 Aug 2023 00:55:52 +0000
Message-ID: <248444.patch.5b9a16eea8ad@nixpkgs.nixlore.dev>
In-Reply-To: <248444@nixpkgs.nixlore.dev>
References: <248444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248444/commits/5b9a16eea8ad4f6e9e5953c6224fe0901df79994
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d87f3e6363e1..830dd4a181dc 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -763,18 +763,35 @@ let
 
       # Issue deprecation warnings recursively over all nested types of the
       # given type. But don't recurse if a type with the same name was already
-      # visited before in order to prevent infinite recursion. So this only
+      # track before in order to prevent infinite recursion. So this only
       # warns once per type name.
-      # Returns the new set of visited type names
-      recursiveWarn = visited: type:
+      # Returns the new set of track type names
+
+      maybeDeprecationWarning =
         let
-          maybeWarn = warnIf (type.deprecationMessage != null)
-            "The type `types.${type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${type.deprecationMessage}";
+          recurse = level: track: type:
+            if type ? recursiveId && track.recursive ? ${type.recursiveId} then
+              track
+            else if level > 10 then
+              track // { potentialInfiniteRecursion = true; }
+            else
+              foldl'
+                (recurse (level + 1))
+                (track // warnIf
+                  (! track.visited ? ${type.name} && type.deprecationMessage != null)
+                  "The type `types.${type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${type.deprecationMessage}" {
+                    visited =
+                      track.visited // { ${type.name} = null; };
+                    recursive = track.recursive // lib.optionalAttrs (type ? recursiveId) { ${type.recursiveId} = null; };
+                })
+                (attrValues type.nestedTypes);
+          result = recurse 0 { visited = { }; recursive = { }; potentialInfiniteRecursion = false; } opt.type;
         in
-          if visited ? ${type.name} then visited
-          else foldl' recursiveWarn (maybeWarn visited // { ${type.name} = null; }) (attrValues type.nestedTypes);
+        warnIf (result.potentialInfiniteRecursion)
+          "The type of option `${showOption loc}' defined in ${showFiles opt.declarations} might have infinitely nested different types: ${toString (attrNames result.visited)}"
+          result;
 
-    in builtins.seq (recursiveWarn {} opt.type) opt //
+    in builtins.seq maybeDeprecationWarning opt //
       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
         inherit (res.defsFinal') highestPrio;
         definitions = map (def: def.value) res.defsFinal;
