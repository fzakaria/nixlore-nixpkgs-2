From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/35] lib/modules: Add attrArgName
Date: Mon, 06 Jun 2022 14:17:00 +0000
Message-ID: <176557.patch.b7f1b131225c@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/b7f1b131225c6311c625abd261a8e779102a2295
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d06f5fa5e4b579639531445daa68b4ef1ae0ad7a)
---
 lib/modules.nix                               |  5 ++-
 lib/tests/modules.sh                          |  1 +
 .../nested-extendModules-with-name.nix        | 33 +++++++++++++++++++
 lib/types.nix                                 |  5 +--
 4 files changed, 41 insertions(+), 3 deletions(-)
 create mode 100644 lib/tests/modules/nested-extendModules-with-name.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 5e6bee6aabe3..817b35895775 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -110,6 +110,7 @@ rec {
                   args ? {}
                 , # This would be remove in the future, Prefer _module.check option instead.
                   check ? true
+                , attrArgName ? "name"
                 }:
     let
       withWarnings = x:
@@ -330,15 +331,17 @@ rec {
         modules ? [],
         specialArgs ? {},
         prefix ? [],
+        attrArgName ? "name",
         }:
           evalModules (evalModulesArgs // {
             modules = regularModules ++ modules;
             specialArgs = evalModulesArgs.specialArgs or {} // specialArgs;
             prefix = extendArgs.prefix or evalModulesArgs.prefix or [];
+            inherit attrArgName;
           });
 
       type = lib.types.submoduleWith {
-        inherit modules specialArgs;
+        inherit modules specialArgs attrArgName;
       };
 
       result = withWarnings {
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index cde4da643937..f461bcfc5c67 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -351,6 +351,7 @@ checkConfigOutput 'ok' config.freeformItems.foo.bar ./adhoc-freeformType-survive
 # because of an `extendModules` bug, issue 168767.
 checkConfigOutput '^1$' config.sub.specialisation.value ./extendModules-168767-imports.nix
 
+checkConfigOutput '^"foo=qux,bar=xyz"$' config.result ./nested-extendModules-with-name.nix
 # doRename works when `warnings` does not exist.
 checkConfigOutput '^1234$' config.c.d.e ./doRename-basic.nix
 # doRename adds a warning.
diff --git a/lib/tests/modules/nested-extendModules-with-name.nix b/lib/tests/modules/nested-extendModules-with-name.nix
new file mode 100644
index 000000000000..2a7395804a4e
--- /dev/null
+++ b/lib/tests/modules/nested-extendModules-with-name.nix
@@ -0,0 +1,33 @@
+{ config, extendModules, lib, ... }:
+let
+  inherit (lib) mkOption types;
+  inherit (types) attrsOf submodule;
+in
+{
+  options = {
+    withKey = mkOption {
+      type = attrsOf (
+        submodule ({ name, ... }: {
+          options.value = mkOption {
+            type = attrsOf (
+              (extendModules {
+                attrArgName = name;
+              }).type
+            );
+          };
+        })
+      );
+    };
+    res = mkOption {
+      type = types.str;
+    };
+    result = mkOption {
+      default = config.withKey.foo.value.qux.withKey.bar.value.xyz.res;
+    };
+  };
+  config = {
+    withKey.foo.value.qux.withKey.bar.value.xyz = { foo, bar, lib, config, ... }: {
+      res = "foo=" + foo + ",bar=" + bar;
+    };
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 666e6502d161..757c64c1512f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -695,6 +695,7 @@ rec {
       { modules
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
+      , attrArgName ? "name"
       , description ? null
       }@attrs:
       let
@@ -724,7 +725,7 @@ rec {
             # &gt; and &lt; wouldn't be encoded correctly so the encoded values
             # would be used, and use of `<` and `>` would break the XML document.
             # It shouldn't cause an issue since this is cosmetic for the manual.
-            _module.args.name = lib.mkOptionDefault "‹name›";
+            _module.args.${attrArgName} = lib.mkOptionDefault "‹name›";
           }] ++ modules;
         };
 
@@ -741,7 +742,7 @@ rec {
         check = x: isAttrs x || isFunction x || path.check x;
         merge = loc: defs:
           (base.extendModules {
-            modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
+            modules = [ { _module.args.${attrArgName} = last loc; } ] ++ allModules defs;
             prefix = loc;
           }).config;
         emptyValue = { value = {}; };
