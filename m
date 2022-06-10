From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/modules: Make unifyModuleSyntax key required, use setDefaultModuleLocation
Date: Fri, 10 Jun 2022 09:45:14 +0000
Message-ID: <177157.patch.1d47fcaee584@nixpkgs.nixlore.dev>
In-Reply-To: <177157@nixpkgs.nixlore.dev>
References: <177157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177157/commits/1d47fcaee584268f38249e500903bb85aedfc025
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be equivalent and perhaps perform better.
---
 lib/modules.nix |  6 ++----
 lib/types.nix   | 19 +++++++++----------
 2 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d823773a2ff8..d8ae497fb2d8 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -455,21 +455,19 @@ rec {
         throw "Module `${key}' has an unsupported attribute `${head (attrNames badAttrs)}'. This is caused by introducing a top-level `config' or `options' attribute. Add configuration attributes immediately on the top level instead, or move all of them (namely: ${toString (attrNames badAttrs)}) into the explicit `config' attribute."
       else
         { _file = toString m._file or file;
+          key = toString m.key or key;
           disabledModules = m.disabledModules or [];
           imports = m.imports or [];
           options = m.options or {};
           config = addFreeformType (addMeta (m.config or {}));
-        } // optionalAttrs (m?key || key != null) {
-          key = toString m.key or key;
         }
     else
       { _file = toString m._file or file;
+        key = toString m.key or key;
         disabledModules = m.disabledModules or [];
         imports = m.require or [] ++ m.imports or [];
         options = {};
         config = addFreeformType (addMeta (removeAttrs m ["_file" "key" "disabledModules" "require" "imports" "freeformType"]));
-      } // optionalAttrs (m?key || key != null) {
-        key = toString m.key or key;
       };
 
   applyModuleArgsIfFunction = key: f: args@{ config, options, lib, ... }: if isFunction f then
diff --git a/lib/types.nix b/lib/types.nix
index 4a224099c925..99dc54518c74 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -579,16 +579,15 @@ rec {
           then value: value
           else value: { config = value; };
 
-        allModules = defs: map ({ value, file }:
-          if isFunction value
-          then setFunctionArgs
-                (args: lib.modules.unifyModuleSyntax file null (value args))
-                (functionArgs value)
-          else if isAttrs value
-          then
-            lib.modules.unifyModuleSyntax file null (shorthandToModule value)
-          else value
-        ) defs;
+        allModules = defs:
+          map
+            ({ value, file }:
+              if isAttrs value
+              then { _file = file; imports = [ (shorthandToModule value) ]; }
+              else if isFunction value
+              then { _file = file; imports = [ value ]; }
+              else value)
+            defs;
 
         base = evalModules {
           inherit specialArgs;
