From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/57] Revert "lib/modules: Add attrArgName"
Date: Mon, 04 Jul 2022 02:13:05 +0000
Message-ID: <180071.patch.c7391036f77a@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/c7391036f77a590daa6eeff6c77b7edad6e92a38
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1a896a3167037ddc0d0f7a73ee98dd898486b475.
---
 lib/modules.nix                               |  5 +--
 lib/tests/modules.sh                          |  2 --
 .../nested-extendModules-with-name.nix        | 33 -------------------
 lib/types.nix                                 |  5 ++-
 4 files changed, 3 insertions(+), 42 deletions(-)
 delete mode 100644 lib/tests/modules/nested-extendModules-with-name.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 2e2b2c64f679..02983b561d9a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -113,7 +113,6 @@ rec {
                   args ? {}
                 , # This would be remove in the future, Prefer _module.check option instead.
                   check ? true
-                , attrArgName ? "name"
                 }:
     let
       withWarnings = x:
@@ -342,17 +341,15 @@ rec {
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
index 466d013ec4d8..f659b99e3081 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -347,8 +347,6 @@ checkConfigOutput 'ok' config.freeformItems.foo.bar ./adhoc-freeformType-survive
 # because of an `extendModules` bug, issue 168767.
 checkConfigOutput '^1$' config.sub.specialisation.value ./extendModules-168767-imports.nix
 
-checkConfigOutput '^"foo=qux,bar=xyz"$' config.result ./nested-extendModules-with-name.nix
-
 cat <<EOF
 ====== module tests ======
 $pass Pass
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
index 0e9d53349543..354714b28733 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -600,7 +600,6 @@ rec {
       { modules
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
-      , attrArgName ? "name"
       , description ? null
       }@attrs:
       let
@@ -630,7 +629,7 @@ rec {
             # &gt; and &lt; wouldn't be encoded correctly so the encoded values
             # would be used, and use of `<` and `>` would break the XML document.
             # It shouldn't cause an issue since this is cosmetic for the manual.
-            _module.args.${attrArgName} = lib.mkOptionDefault "‹name›";
+            _module.args.name = lib.mkOptionDefault "‹name›";
           }] ++ modules;
         };
 
@@ -647,7 +646,7 @@ rec {
         check = x: isAttrs x || isFunction x || path.check x;
         merge = loc: defs:
           (base.extendModules {
-            modules = [ { _module.args.${attrArgName} = last loc; } ] ++ allModules defs;
+            modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
             prefix = loc;
           }).config;
         emptyValue = { value = {}; };
