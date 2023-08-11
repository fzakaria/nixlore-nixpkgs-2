From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.types.fix: init and use it for a bunch of types
Date: Fri, 11 Aug 2023 00:55:51 +0000
Message-ID: <248444.patch.550a87388659@nixpkgs.nixlore.dev>
In-Reply-To: <248444@nixpkgs.nixlore.dev>
References: <248444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248444/commits/550a87388659adbdb504a4a5895dc8bbb4debe80
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix                                 |  5 +++
 nixos/modules/services/games/freeciv.nix      |  6 +--
 nixos/modules/services/mail/davmail.nix       |  5 ++-
 nixos/modules/services/networking/unbound.nix |  9 ++--
 nixos/modules/services/web-apps/akkoma.nix    |  6 +--
 pkgs/pkgs-lib/formats.nix                     | 41 +++++++++----------
 6 files changed, 39 insertions(+), 33 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index ddd37f260c9a..62418846b073 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -848,6 +848,11 @@ rec {
         functor = (defaultFunctor name) // { payload = values; binOp = a: b: unique (a ++ b); };
       };
 
+    fix = f:
+      let
+        result = lib.mapAttrs (name: value: value // { recursiveId = name; }) (f result);
+      in result;
+
     # Either value of type `t1` or `t2`.
     either = t1: t2: mkOptionType rec {
       name = "either";
diff --git a/nixos/modules/services/games/freeciv.nix b/nixos/modules/services/games/freeciv.nix
index bba27ae4cb5f..3e9b387a8496 100644
--- a/nixos/modules/services/games/freeciv.nix
+++ b/nixos/modules/services/games/freeciv.nix
@@ -5,14 +5,14 @@ let
   inherit (config.users) groups;
   rootDir = "/run/freeciv";
   argsFormat = {
-    type = with lib.types; let
+    type = with lib.types; (fix (final: {
       valueType = nullOr (oneOf [
         bool int float str
-        (listOf valueType)
+        (listOf final.valueType)
       ]) // {
         description = "freeciv-server params";
       };
-    in valueType;
+    })).valueType;
     generate = name: value:
       let mkParam = k: v:
             if v == null then []
diff --git a/nixos/modules/services/mail/davmail.nix b/nixos/modules/services/mail/davmail.nix
index 9cdb435af4a1..8044fe9e27bc 100644
--- a/nixos/modules/services/mail/davmail.nix
+++ b/nixos/modules/services/mail/davmail.nix
@@ -6,10 +6,11 @@ let
 
   cfg = config.services.davmail;
 
-  configType = with types;
-    oneOf [ (attrsOf configType) str int bool ] // {
+  configType = with types; (fix (final: {
+    valueType = oneOf [ (attrsOf final.valueType) str int bool ] // {
       description = "davmail config type (str, int, bool or attribute set thereof)";
     };
+  })).valueType;
 
   toStr = val: if isBool val then boolToString val else toString val;
 
diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 0426dbb0c83c..e745f963968b 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -108,11 +108,11 @@ in {
         default = {};
         type = with types; submodule {
 
-          freeformType = let
+          freeformType = (types.fix (final: {
             validSettingsPrimitiveTypes = oneOf [ int str bool float ];
-            validSettingsTypes = oneOf [ validSettingsPrimitiveTypes (listOf validSettingsPrimitiveTypes) ];
-            settingsType = oneOf [ str (attrsOf validSettingsTypes) ];
-          in attrsOf (oneOf [ settingsType (listOf settingsType) ])
+            validSettingsTypes = oneOf [ final.validSettingsPrimitiveTypes (listOf final.validSettingsPrimitiveTypes) ];
+            settingsType = oneOf [ str (attrsOf final.validSettingsTypes) ];
+            result = attrsOf (oneOf [ final.settingsType (listOf final.settingsType) ])
               // { description = ''
                 unbound.conf configuration type. The format consist of an attribute
                 set of settings. Each settings can be either one value, a list of
@@ -120,6 +120,7 @@ in {
                 strings, booleans or floats.
               '';
             };
+          })).result;
 
           options = {
             remote-control.control-enable = mkOption {
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 8d1775258612..95520d88899d 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -39,12 +39,12 @@ let
     inherit (str) merge;
   };
 
-  elixirValue = let
+  elixirValue = (types.fix (final: {
     elixirValue' = with types;
-      nullOr (oneOf [ bool int float str (attrsOf elixirValue') (listOf elixirValue') ]) // {
+      nullOr (oneOf [ bool int float str (attrsOf final.elixirValue') (listOf final.elixirValue') ]) // {
         description = "Elixir value";
       };
-  in elixirValue';
+  })).elixirValue';
 
   frontend = {
     options = {
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 3a47d3dc849c..d5abbe60aee5 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -36,19 +36,19 @@ rec {
 
   json = {}: {
 
-    type = with lib.types; let
+    type = with lib.types; (fix (final: {
       valueType = nullOr (oneOf [
         bool
         int
         float
         str
         path
-        (attrsOf valueType)
-        (listOf valueType)
+        (attrsOf final.valueType)
+        (listOf final.valueType)
       ]) // {
         description = "JSON value";
       };
-    in valueType;
+    })).valueType;
 
     generate = name: value: pkgs.callPackage ({ runCommand, jq }: runCommand name {
       nativeBuildInputs = [ jq ];
@@ -70,19 +70,19 @@ rec {
       json2yaml "$valuePath" "$out"
     '') {};
 
-    type = with lib.types; let
+    type = with lib.types; (fix (final: {
       valueType = nullOr (oneOf [
         bool
         int
         float
         str
         path
-        (attrsOf valueType)
-        (listOf valueType)
+        (attrsOf final.valueType)
+        (listOf final.valueType)
       ]) // {
         description = "YAML value";
       };
-    in valueType;
+    })).valueType;
 
   };
 
@@ -196,19 +196,19 @@ rec {
   };
 
   toml = {}: json {} // {
-    type = with lib.types; let
+    type = with lib.types; (fix (final: {
       valueType = oneOf [
         bool
         int
         float
         str
         path
-        (attrsOf valueType)
-        (listOf valueType)
+        (attrsOf final.valueType)
+        (listOf final.valueType)
       ] // {
         description = "TOML value";
       };
-    in valueType;
+    })).valueType;
 
     generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
       nativeBuildInputs = [ remarshal ];
@@ -310,20 +310,19 @@ rec {
         '';
     in
     {
-      type = with lib.types; let
+      type = with lib.types; attrsOf (attrsOf (fix (final: {
         valueType = nullOr
           (oneOf [
             bool
             int
             float
             str
-            (attrsOf valueType)
-            (listOf valueType)
+            (attrsOf final.valueType)
+            (listOf final.valueType)
           ]) // {
           description = "Elixir value";
         };
-      in
-      attrsOf (attrsOf (valueType));
+      })).valueType);
 
       lib =
         let
@@ -420,19 +419,19 @@ rec {
   # Outputs a succession of Python variable assignments
   # Useful for many Django-based services
   pythonVars = {}: {
-    type = with lib.types; let
+    type = with lib.types; attrsOf (types.fix (final: {
       valueType = nullOr(oneOf [
         bool
         float
         int
         path
         str
-        (attrsOf valueType)
-        (listOf valueType)
+        (attrsOf final.valueType)
+        (listOf final.valueType)
       ]) // {
         description = "Python value";
       };
-    in attrsOf valueType;
+    })).valueType;
     generate = name: value: pkgs.callPackage ({ runCommand, python3, black }: runCommand name {
       nativeBuildInputs = [ python3 black ];
       value = builtins.toJSON value;
