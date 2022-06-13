From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: Add attrArgName
Date: Mon, 13 Jun 2022 22:25:47 +0000
Message-ID: <177576.patch.d06f5fa5e4b5@nixpkgs.nixlore.dev>
In-Reply-To: <177576@nixpkgs.nixlore.dev>
References: <177576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177576/commits/d06f5fa5e4b579639531445daa68b4ef1ae0ad7a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                               |  5 ++-
 lib/tests/modules.sh                          |  2 ++
 .../nested-extendModules-with-name.nix        | 33 +++++++++++++++++++
 lib/types.nix                                 |  5 +--
 4 files changed, 42 insertions(+), 3 deletions(-)
 create mode 100644 lib/tests/modules/nested-extendModules-with-name.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index d8ae497fb2d8..b36f1bb57a56 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -113,6 +113,7 @@ rec {
                   args ? {}
                 , # This would be remove in the future, Prefer _module.check option instead.
                   check ? true
+                , attrArgName ? "name"
                 }:
     let
       withWarnings = x:
@@ -341,15 +342,17 @@ rec {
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
index 36af32ca89da..8f58b53da51d 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -337,6 +337,8 @@ checkConfigOutput 'ok' config.freeformItems.foo.bar ./adhoc-freeformType-survive
 # because of an `extendModules` bug, issue 168767.
 checkConfigOutput '^1$' config.sub.specialisation.value ./extendModules-168767-imports.nix
 
+checkConfigOutput '^"foo=qux,bar=xyz"$' config.result ./nested-extendModules-with-name.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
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
index caaa6dccc6d4..8a60eb63f43a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -570,6 +570,7 @@ rec {
       { modules
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
+      , attrArgName ? "name"
       , description ? null
       }@attrs:
       let
@@ -599,7 +600,7 @@ rec {
             # &gt; and &lt; wouldn't be encoded correctly so the encoded values
             # would be used, and use of `<` and `>` would break the XML document.
             # It shouldn't cause an issue since this is cosmetic for the manual.
-            _module.args.name = lib.mkOptionDefault "‹name›";
+            _module.args.${attrArgName} = lib.mkOptionDefault "‹name›";
           }] ++ modules;
         };
 
@@ -616,7 +617,7 @@ rec {
         check = x: isAttrs x || isFunction x || path.check x;
         merge = loc: defs:
           (base.extendModules {
-            modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
+            modules = [ { _module.args.${attrArgName} = last loc; } ] ++ allModules defs;
             prefix = loc;
           }).config;
         emptyValue = { value = {}; };
