From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/57] lib/modules: Add attrArgName
Date: Mon, 04 Jul 2022 02:13:00 +0000
Message-ID: <180071.patch.6bfc4600a434@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/6bfc4600a434d5cb5acb67cb6c0a3fda4a1d27e2
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d06f5fa5e4b579639531445daa68b4ef1ae0ad7a)
---
 lib/modules.nix                               |  5 ++-
 lib/tests/modules.sh                          |  2 ++
 .../nested-extendModules-with-name.nix        | 33 +++++++++++++++++++
 lib/types.nix                                 |  5 +--
 4 files changed, 42 insertions(+), 3 deletions(-)
 create mode 100644 lib/tests/modules/nested-extendModules-with-name.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 02983b561d9a..2e2b2c64f679 100644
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
index f659b99e3081..466d013ec4d8 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -347,6 +347,8 @@ checkConfigOutput 'ok' config.freeformItems.foo.bar ./adhoc-freeformType-survive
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
index 354714b28733..0e9d53349543 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -600,6 +600,7 @@ rec {
       { modules
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
+      , attrArgName ? "name"
       , description ? null
       }@attrs:
       let
@@ -629,7 +630,7 @@ rec {
             # &gt; and &lt; wouldn't be encoded correctly so the encoded values
             # would be used, and use of `<` and `>` would break the XML document.
             # It shouldn't cause an issue since this is cosmetic for the manual.
-            _module.args.name = lib.mkOptionDefault "‹name›";
+            _module.args.${attrArgName} = lib.mkOptionDefault "‹name›";
           }] ++ modules;
         };
 
@@ -646,7 +647,7 @@ rec {
         check = x: isAttrs x || isFunction x || path.check x;
         merge = loc: defs:
           (base.extendModules {
-            modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
+            modules = [ { _module.args.${attrArgName} = last loc; } ] ++ allModules defs;
             prefix = loc;
           }).config;
         emptyValue = { value = {}; };
