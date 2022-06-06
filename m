From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] Revert "lib/modules: Add attrArgName"
Date: Mon, 06 Jun 2022 14:17:05 +0000
Message-ID: <176557.patch.84d6ecbcb73f@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/84d6ecbcb73fa533c343e517da9c686d43166e31
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1a896a3167037ddc0d0f7a73ee98dd898486b475.
---
 lib/modules.nix                               |  5 +--
 lib/tests/modules.sh                          |  3 ++
 .../nested-extendModules-with-name.nix        | 33 -------------------
 lib/types.nix                                 |  5 ++-
 4 files changed, 6 insertions(+), 40 deletions(-)
 delete mode 100644 lib/tests/modules/nested-extendModules-with-name.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 817b35895775..5e6bee6aabe3 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -110,7 +110,6 @@ rec {
                   args ? {}
                 , # This would be remove in the future, Prefer _module.check option instead.
                   check ? true
-                , attrArgName ? "name"
                 }:
     let
       withWarnings = x:
@@ -331,17 +330,15 @@ rec {
         modules ? [],
         specialArgs ? {},
         prefix ? [],
-        attrArgName ? "name",
         }:
           evalModules (evalModulesArgs // {
             modules = regularModules ++ modules;
             specialArgs = evalModulesArgs.specialArgs or {} // specialArgs;
             prefix = extendArgs.prefix or evalModulesArgs.prefix or [];
-            inherit attrArgName;
           });
 
       type = lib.types.submoduleWith {
-        inherit modules specialArgs attrArgName;
+        inherit modules specialArgs;
       };
 
       result = withWarnings {
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index f461bcfc5c67..d0fc494d7c24 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -352,6 +352,9 @@ checkConfigOutput 'ok' config.freeformItems.foo.bar ./adhoc-freeformType-survive
 checkConfigOutput '^1$' config.sub.specialisation.value ./extendModules-168767-imports.nix
 
 checkConfigOutput '^"foo=qux,bar=xyz"$' config.result ./nested-extendModules-with-name.nix
+
+checkConfigOutput '^"foo=qux,bar=xyz"$' config.result ./nested-extendModules-with-name.nix
+
 # doRename works when `warnings` does not exist.
 checkConfigOutput '^1234$' config.c.d.e ./doRename-basic.nix
 # doRename adds a warning.
diff --git a/lib/tests/modules/nested-extendModules-with-name.nix b/lib/tests/modules/nested-extendModules-with-name.nix
deleted file mode 100644
index 2a7395804a4e..000000000000
--- a/lib/tests/modules/nested-extendModules-with-name.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ config, extendModules, lib, ... }:
-let
-  inherit (lib) mkOption types;
-  inherit (types) attrsOf submodule;
-in
-{
-  options = {
-    withKey = mkOption {
-      type = attrsOf (
-        submodule ({ name, ... }: {
-          options.value = mkOption {
-            type = attrsOf (
-              (extendModules {
-                attrArgName = name;
-              }).type
-            );
-          };
-        })
-      );
-    };
-    res = mkOption {
-      type = types.str;
-    };
-    result = mkOption {
-      default = config.withKey.foo.value.qux.withKey.bar.value.xyz.res;
-    };
-  };
-  config = {
-    withKey.foo.value.qux.withKey.bar.value.xyz = { foo, bar, lib, config, ... }: {
-      res = "foo=" + foo + ",bar=" + bar;
-    };
-  };
-}
diff --git a/lib/types.nix b/lib/types.nix
index 757c64c1512f..666e6502d161 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -695,7 +695,6 @@ rec {
       { modules
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
-      , attrArgName ? "name"
       , description ? null
       }@attrs:
       let
@@ -725,7 +724,7 @@ rec {
             # &gt; and &lt; wouldn't be encoded correctly so the encoded values
             # would be used, and use of `<` and `>` would break the XML document.
             # It shouldn't cause an issue since this is cosmetic for the manual.
-            _module.args.${attrArgName} = lib.mkOptionDefault "‹name›";
+            _module.args.name = lib.mkOptionDefault "‹name›";
           }] ++ modules;
         };
 
@@ -742,7 +741,7 @@ rec {
         check = x: isAttrs x || isFunction x || path.check x;
         merge = loc: defs:
           (base.extendModules {
-            modules = [ { _module.args.${attrArgName} = last loc; } ] ++ allModules defs;
+            modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
             prefix = loc;
           }).config;
         emptyValue = { value = {}; };
