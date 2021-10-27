From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] types.submoduleWith: Add evalModules function
Date: Wed, 27 Oct 2021 11:32:25 +0000
Message-ID: <143133.patch.1d47682116b0@nixpkgs.nixlore.dev>
In-Reply-To: <143133@nixpkgs.nixlore.dev>
References: <143133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143133/commits/1d47682116b08a0a25efa38d49a4c5811b6e9f64
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to write configuration systems that can be
reused as submodules, by writing the configuration system as a
type, exposing the type (e.g. in a flake lib attribute), and
using the type's evalModules function in the configuration
system's own wiring.
---
 lib/tests/modules.sh                | 11 ++++++++++
 lib/tests/modules/eval-via-type.nix | 10 +++++++++
 lib/types.nix                       | 32 +++++++++++++++++++----------
 3 files changed, 42 insertions(+), 11 deletions(-)
 create mode 100644 lib/tests/modules/eval-via-type.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index b51db91f6b07..a17a089cf61e 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -274,6 +274,17 @@ checkConfigError 'A definition for option .fun.\[function body\]. is not of type
 checkConfigOutput "b a" config.result ./functionTo/list-order.nix
 checkConfigOutput "a c" config.result ./functionTo/merging-attrs.nix
 
+## types.submoduleWith.evalModules {}
+# This tests another entrypoint, so it doesn't use the normal test utilities.
+if nix-instantiate --expr 'import ./eval-via-type.nix {}' --eval-only --show-trace --json --strict -A config.foo.enable 2>/dev/null | grep --silent true
+then
+    pass=$((pass + 1))
+else
+    echo 2>&1 "eval-via-type failed"
+    fail=$((fail + 1))
+fi
+
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/eval-via-type.nix b/lib/tests/modules/eval-via-type.nix
new file mode 100644
index 000000000000..4da249237a1d
--- /dev/null
+++ b/lib/tests/modules/eval-via-type.nix
@@ -0,0 +1,10 @@
+{ lib ? import ../.. }:
+
+{
+  inherit ((lib.types.submoduleWith {
+    modules = [ { options.foo.enable = lib.mkEnableOption "foo"; } ];
+    specialArgs.modulesPath = ./.;
+  }).evalModules {
+    modules = [ { config.foo.enable = true; } ];
+  }) config options;
+}
diff --git a/lib/types.nix b/lib/types.nix
index c2532065d7ea..50bd979fd0b1 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -501,20 +501,30 @@ rec {
       let
         inherit (lib.modules) evalModules;
 
+        evalTypeModules =
+          { modules ? [] # Extra modules
+          , specialArgs ? {} # Extra specialArgs
+          , prefix ? [] # Like lib.evalModules
+          }:
+          evalModules {
+            modules = attrs.modules or [] ++ modules;
+            specialArgs = attrs.specialArgs or {} // specialArgs;
+            inherit prefix;
+          };
+
         coerce = unify: value: if isFunction value
           then setFunctionArgs (args: unify (value args)) (functionArgs value)
           else unify (if shorthandOnlyDefinesConfig then { config = value; } else value);
 
-        allModules = defs: modules ++ imap1 (n: { value, file }:
+        allModules = defs: imap1 (n: { value, file }:
           if isAttrs value || isFunction value then
             # Annotate the value with the location of its definition for better error messages
             coerce (lib.modules.unifyModuleSyntax file "${toString file}-${toString n}") value
           else value
         ) defs;
 
-        freeformType = (evalModules {
-          inherit modules specialArgs;
-          args.name = "‹name›";
+        freeformType = (evalTypeModules {
+          modules = [ { _module.args.name = "‹name›"; } ];
         })._module.freeformType;
 
       in
@@ -523,15 +533,13 @@ rec {
         description = freeformType.description or name;
         check = x: isAttrs x || isFunction x || path.check x;
         merge = loc: defs:
-          (evalModules {
-            modules = allModules defs;
-            inherit specialArgs;
-            args.name = last loc;
+          (evalTypeModules {
+            modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
             prefix = loc;
           }).config;
         emptyValue = { value = {}; };
-        getSubOptions = prefix: (evalModules
-          { inherit modules prefix specialArgs;
+        getSubOptions = prefix: (evalTypeModules
+          { inherit prefix specialArgs;
             # This is a work-around due to the fact that some sub-modules,
             # such as the one included in an attribute set, expects a "args"
             # attribute to be given to the sub-module. As the option
@@ -547,7 +555,7 @@ rec {
             # &gt; and &lt; wouldn't be encoded correctly so the encoded values
             # would be used, and use of `<` and `>` would break the XML document.
             # It shouldn't cause an issue since this is cosmetic for the manual.
-            args.name = "‹name›";
+            modules = [{ config._module.args.name = "‹name›"; }];
           }).options // optionalAttrs (freeformType != null) {
             # Expose the sub options of the freeform type. Note that the option
             # discovery doesn't care about the attribute name used here, so this
@@ -581,6 +589,8 @@ rec {
               else throw "A submoduleWith option is declared multiple times with conflicting shorthandOnlyDefinesConfig values";
           };
         };
+      } // {
+        evalModules = evalTypeModules;
       };
 
     # A value from a set of allowed ones.
