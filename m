From: "Babbaj" <babbaj45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: Add mkPostMerge
Date: Thu, 27 Jan 2022 22:56:27 +0000
Message-ID: <157070.patch.40045d79b6a3@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070/commits/40045d79b6a38c001dac54e3a04f91ba3a09421d
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  2 +-
 lib/modules.nix | 44 ++++++++++++++++++++++++++++++++++----------
 2 files changed, 35 insertions(+), 11 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 2dfe62e82a8b..6733f6b0ec39 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -115,7 +115,7 @@ let
       applyIfFunction mergeModules
       mergeModules' mergeOptionDecls evalOptionValue mergeDefinitions
       pushDownProperties dischargeProperties filterOverrides
-      sortProperties fixupOptionType mkIf mkAssert mkMerge mkOverride
+      sortProperties fixupOptionType mkIf mkAssert mkMerge mkOverride mkPostMerge
       mkOptionDefault mkDefault mkImageMediaOverride mkForce mkVMOverride
       mkFixStrictness mkOrder mkBefore mkAfter mkAliasDefinitions
       mkAliasAndWrapDefinitions fixMergeModules mkRemovedOptionModule
diff --git a/lib/modules.nix b/lib/modules.nix
index c68bbfcaa3e0..42ff589585d6 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -621,30 +621,34 @@ rec {
   mergeDefinitions = loc: type: defs: rec {
     defsFinal' =
       let
+        # Extract the final map functions and unwrap their contents
+        defs' = extractPostMergeDefs defs;
+
         # Process mkMerge and mkIf properties.
-        defs' = concatMap (m:
+        defs'' = concatMap (m:
           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
-        ) defs;
+        ) defs'.values;
 
         # Process mkOverride properties.
-        defs'' = filterOverrides' defs';
+        defs''' = filterOverrides' defs'';
 
         # Sort mkOrder properties.
-        defs''' =
+        defs'''' =
           # Avoid sorting if we don't have to.
-          if any (def: def.value._type or "" == "order") defs''.values
-          then sortProperties defs''.values
-          else defs''.values;
+          if any (def: def.value._type or "" == "order") defs'''.values
+          then sortProperties defs'''.values
+          else defs'''.values;
       in {
-        values = defs''';
-        inherit (defs'') highestPrio;
+        postMergeFns = defs'.functions;
+        values = defs'''';
+        inherit (defs''') highestPrio;
       };
     defsFinal = defsFinal'.values;
 
     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
     mergedValue =
       if isDefined then
-        if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
+        if all (def: type.check def.value) defsFinal then applyAll defsFinal'.postMergeFns (type.merge loc defsFinal)
         else let allInvalid = filter (def: ! type.check def.value) defsFinal;
         in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
       else
@@ -681,6 +685,8 @@ rec {
       map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
     else if cfg._type or "" == "override" then
       map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
+    else if cfg._type or "" == "postmerge" then
+      map (mapAttrs (n: v: mkPostMerge cfg.f v)) (pushDownProperties cfg.content)
     else # FIXME: handle mkOrder?
       [ cfg ];
 
@@ -708,6 +714,19 @@ rec {
     else
       [ def ];
 
+  # Apply a list of functions starting from the left.
+  applyAll = functions: x:
+    foldl' (acc: f: f acc) x functions;
+
+  /* Given a list of config values, extract the map functions for later use
+     and unwrap the contents so they can be processed the same as the others.
+  */
+  extractPostMergeDefs = defs:
+    {
+      functions = map (def: def.value.f) (filter (def: def.value._type or "" == "postmerge") defs);
+      values = map (def: if def.value._type or ""  == "postmerge" then def // { value = def.value.content; } else def) defs;
+    };
+
   /* Given a list of config values, process the mkOverride properties,
      that is, return the values that have the highest (that is,
      numerically lowest) priority, and strip the mkOverride
@@ -796,6 +815,11 @@ rec {
       inherit priority content;
     };
 
+  mkPostMerge = f: content:
+    { _type = "postmerge";
+      inherit f content;
+    };
+
   mkOptionDefault = mkOverride 1500; # priority of option defaults
   mkDefault = mkOverride 1000; # used in config sections of non-user modules to set a default
   mkImageMediaOverride = mkOverride 60; # image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow user to mkForce
