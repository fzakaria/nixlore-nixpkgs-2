From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos: prepare for `either` submodule fix
Date: Thu, 29 Dec 2022 12:44:58 +0000
Message-ID: <208227.patch.e8fba92ebbc0@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227/commits/e8fba92ebbc0ead62048481180ce0e22e745c084
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepares in-tree modules for a future change that will make `either`
look for suboptions:

- use `types.recursive` instead of manual fixed points
- fix broken options that previously did not cause errors (e.g. missing
  descriptions)

As an aside, the `tor` module really has too many options...
---
 nixos/modules/programs/firejail.nix           |  2 +-
 nixos/modules/services/backup/btrbk.nix       |  2 +-
 nixos/modules/services/games/freeciv.nix      |  9 ++--
 nixos/modules/services/mail/davmail.nix       |  2 +-
 nixos/modules/services/mail/rspamd.nix        |  6 ++-
 .../services/network-filesystems/moosefs.nix  |  6 +--
 nixos/modules/services/networking/ncdns.nix   |  2 +-
 nixos/modules/services/networking/searx.nix   | 10 ++---
 .../services/networking/znc/default.nix       | 14 +++---
 nixos/modules/services/security/certmgr.nix   |  2 +-
 nixos/modules/services/security/tor.nix       | 39 ++++++++++++++---
 nixos/modules/services/web-apps/akkoma.nix    | 10 ++---
 .../modules/services/web-apps/limesurvey.nix  |  2 +-
 .../modules/services/web-servers/traefik.nix  | 26 ++++++-----
 .../web-servers/trafficserver/default.nix     |  9 ++--
 nixos/modules/services/web-servers/uwsgi.nix  | 13 +++---
 nixos/modules/services/x11/picom.nix          |  2 +-
 pkgs/pkgs-lib/formats.nix                     | 43 +++++++++++--------
 18 files changed, 109 insertions(+), 90 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 6f79c13d94b4..046c31ce64f6 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -53,7 +53,7 @@ in {
           desktop = mkOption {
             type = types.nullOr types.path;
             default = null;
-            description = lib.mkDoc ".desktop file to modify. Only necessary if it uses the absolute path to the executable.";
+            description = lib.mdDoc ".desktop file to modify. Only necessary if it uses the absolute path to the executable.";
             example = literalExpression ''"''${pkgs.firefox}/share/applications/firefox.desktop"'';
           };
           profile = mkOption {
diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index b6eb68cc43f1..00effcefd284 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -106,7 +106,7 @@ in
                   '';
                 };
                 settings = mkOption {
-                  type = let t = types.attrsOf (types.either types.str (t // { description = "instances of this type recursively"; })); in t;
+                  type = types.recursive (t: types.attrsOf (types.either types.str t));
                   default = { };
                   example = {
                     snapshot_preserve_min = "2d";
diff --git a/nixos/modules/services/games/freeciv.nix b/nixos/modules/services/games/freeciv.nix
index 8b340bb161a5..43103782aa1a 100644
--- a/nixos/modules/services/games/freeciv.nix
+++ b/nixos/modules/services/games/freeciv.nix
@@ -5,14 +5,13 @@ let
   inherit (config.users) groups;
   rootDir = "/run/freeciv";
   argsFormat = {
-    type = with lib.types; let
-      valueType = nullOr (oneOf [
+    type = with lib.types; recursive (t:
+      nullOr (oneOf [
         bool int float str
-        (listOf valueType)
-      ]) // {
+        (listOf t)
+      ])) // {
         description = "freeciv-server params";
       };
-    in valueType;
     generate = name: value:
       let mkParam = k: v:
             if v == null then []
diff --git a/nixos/modules/services/mail/davmail.nix b/nixos/modules/services/mail/davmail.nix
index 483f591a7268..fe9bc84630f5 100644
--- a/nixos/modules/services/mail/davmail.nix
+++ b/nixos/modules/services/mail/davmail.nix
@@ -7,7 +7,7 @@ let
   cfg = config.services.davmail;
 
   configType = with types;
-    oneOf [ (attrsOf configType) str int bool ] // {
+    recursive (t: oneOf [ (attrsOf t) str int bool ]) // {
       description = "davmail config type (str, int, bool or attribute set thereof)";
     };
 
diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index f9be9024dd4f..44090dad4028 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -24,12 +24,14 @@ let
       };
       owner = mkOption {
         type = types.str;
-        default = "${cfg.user}";
+        default = cfg.user;
+        defaultText = lib.literalExpression "cfg.user";
         description = lib.mdDoc "Owner to set on unix socket";
       };
       group = mkOption {
         type = types.str;
-        default = "${cfg.group}";
+        default = cfg.group;
+        defaultText = lib.literalExpression "cfg.group";
         description = lib.mdDoc "Group to set on unix socket";
       };
       rawEntry = mkOption {
diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
index ab82a2a07dd4..6c4cf2124058 100644
--- a/nixos/modules/services/network-filesystems/moosefs.nix
+++ b/nixos/modules/services/network-filesystems/moosefs.nix
@@ -17,9 +17,9 @@ let
 
     in {
       type = with types; let
-        valueType = oneOf ([
-          (listOf valueType)
-        ] ++ allowedTypes) // {
+        valueType = recursive (t: oneOf ([
+          (listOf t)
+        ] ++ allowedTypes)) // {
           description = "Flat key-value file";
         };
       in attrsOf valueType;
diff --git a/nixos/modules/services/networking/ncdns.nix b/nixos/modules/services/networking/ncdns.nix
index cc97beb14e01..ae768dbc8cbe 100644
--- a/nixos/modules/services/networking/ncdns.nix
+++ b/nixos/modules/services/networking/ncdns.nix
@@ -12,7 +12,7 @@ let
   valueType = with types; oneOf [ int str bool path ]
     // { description = "setting type (integer, string, bool or path)"; };
 
-  configType = with types; attrsOf (nullOr (either valueType configType))
+  configType = with types; recursive (t: attrsOf (nullOr (either valueType t)))
     // { description = ''
           ncdns.conf configuration type. The format consists of an
           attribute set of settings. Each setting can be either `null`,
diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 6c57ddbde2d4..0ed3d2106e79 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -7,6 +7,8 @@ let
 
   cfg = config.services.searx;
 
+  settingsFormat = pkgs.formats.json {};
+
   settingsFile = pkgs.writeText "settings.yml"
     (builtins.toJSON cfg.settings);
 
@@ -25,12 +27,6 @@ let
     done
   '';
 
-  settingType = with types; (oneOf
-    [ bool int float str
-      (listOf settingType)
-      (attrsOf settingType)
-    ]) // { description = "JSON value"; };
-
 in
 
 {
@@ -66,7 +62,7 @@ in
       };
 
       settings = mkOption {
-        type = types.attrsOf settingType;
+        type = types.attrsOf settingsFormat.type;
         default = { };
         example = literalExpression ''
           { server.port = 8080;
diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index 2befab373ba0..f89d98f6fd85 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -61,16 +61,12 @@ let
     in
       concatStringsSep "\n" (toLines cfg.config);
 
-  semanticTypes = with types; rec {
+  zncConfType = with types; let
     zncAtom = nullOr (oneOf [ int bool str ]);
+  in recursive (zncConf: let
     zncAttr = attrsOf (nullOr zncConf);
-    zncAll = oneOf [ zncAtom (listOf zncAtom) zncAttr ];
-    zncConf = attrsOf (zncAll // {
-      # Since this is a recursive type and the description by default contains
-      # the description of its subtypes, infinite recursion would occur without
-      # explicitly breaking this cycle
-      description = "znc values (null, atoms (str, int, bool), list of atoms, or attrsets of znc values)";
-    });
+  in attrsOf (oneOf [ zncAtom (listOf zncAtom) zncAttr ])) // {
+    description = "znc values (null, atoms (str, int, bool), list of atoms, or attrsets of znc values)";
   };
 
 in
@@ -123,7 +119,7 @@ in
       };
 
       config = mkOption {
-        type = semanticTypes.zncConf;
+        type = zncConfType;
         default = {};
         example = literalExpression ''
           {
diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
index ca4cf5084722..7be137fd9309 100644
--- a/nixos/modules/services/security/certmgr.nix
+++ b/nixos/modules/services/security/certmgr.nix
@@ -118,7 +118,7 @@ in
           service = mkOption {
             type = nullOr str;
             default = null;
-            description = lib.mdDoc "The service on which to perform \<action\> after fetching.";
+            description = lib.mdDoc "The service on which to perform {option}`action` after fetching.";
           };
 
           action = mkOption {
diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 2aa2964f8818..8fa3d29074e3 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -64,6 +64,7 @@ let
   };
   optionPort = mkOption {
     type = with types; nullOr (oneOf [port (enum ["auto"])]);
+    description = lib.mdDoc (descriptionGeneric "");
     default = null;
   };
   optionPorts = optionName: mkOption {
@@ -78,8 +79,16 @@ let
         addr = optionAddress;
         port = optionPort;
         flags = optionFlags;
-        SessionGroup = mkOption { type = nullOr int; default = null; };
-      } // genAttrs isolateFlags (name: mkOption { type = types.bool; default = false; });
+        SessionGroup = mkOption {
+          type = nullOr int;
+          default = null;
+          description = lib.mdDoc (descriptionGeneric "SessionGroup");
+        };
+      } // genAttrs isolateFlags (name: mkOption {
+        type = types.bool;
+        description = lib.mdDoc (descriptionGeneric name);
+        default = false;
+      });
       config = {
         flags = filter (name: config.${name} == true) isolateFlags ++
                 optional (config.SessionGroup != null) "SessionGroup=${toString config.SessionGroup}";
@@ -113,8 +122,16 @@ let
           addr = optionAddress;
           port = optionPort;
           flags = optionFlags;
-          SessionGroup = mkOption { type = nullOr int; default = null; };
-        } // genAttrs flags (name: mkOption { type = types.bool; default = false; });
+          SessionGroup = mkOption {
+            type = nullOr int;
+            default = null;
+            description = lib.mdDoc (descriptionGeneric "SessionGroup");
+          };
+        } // genAttrs flags (name: mkOption {
+          type = types.bool;
+          description = lib.mdDoc (descriptionGeneric name);
+          default = false;
+        });
         config = mkIf doConfig { # Only add flags in SOCKSPort to avoid duplicates
           flags = filter (name: config.${name} == true) flags ++
                   optional (config.SessionGroup != null) "SessionGroup=${toString config.SessionGroup}";
@@ -123,6 +140,7 @@ let
     ];
   optionFlags = mkOption {
     type = with types; listOf str;
+    description = lib.mdDoc (descriptionGeneric "");
     default = [];
   };
   optionORPort = optionName: mkOption {
@@ -138,7 +156,11 @@ let
           addr = optionAddress;
           port = optionPort;
           flags = optionFlags;
-        } // genAttrs flags (name: mkOption { type = types.bool; default = false; });
+        } // genAttrs flags (name: mkOption {
+          type = types.bool;
+          description = lib.mdDoc (descriptionGeneric name);
+          default = false;
+        });
         config = {
           flags = filter (name: config.${name} == true) flags;
         };
@@ -475,6 +497,7 @@ in
                           port = optionPort;
                         };
                       }));
+                      description = lib.mdDoc "The HiddenServicePort's target.";
                     };
                   };
                 }))
@@ -595,7 +618,11 @@ in
                   flags = optionFlags;
                   addr = optionAddress;
                   port = optionPort;
-                } // genAttrs flags (name: mkOption { type = types.bool; default = false; });
+                } // genAttrs flags (name: mkOption {
+                  type = types.bool;
+                  description = lib.mdDoc (descriptionGeneric name);
+                  default = false;
+                });
                 config = {
                   flags = filter (name: config.${name} == true) flags;
                 };
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 47ba53e42221..a5a9f3680b6f 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -39,12 +39,10 @@ let
     inherit (str) merge;
   };
 
-  elixirValue = let
-    elixirValue' = with types;
-      nullOr (oneOf [ bool int float str (attrsOf elixirValue') (listOf elixirValue') ]) // {
-        description = "Elixir value";
-      };
-  in elixirValue';
+  elixirValue = with types; recursive (t:
+    nullOr (oneOf [ bool int float str (attrsOf t) (listOf t) ])) // {
+      description = "Elixir value";
+    };
 
   frontend = {
     options = {
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 7093d1de0dac..2a0d16357baa 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -14,7 +14,7 @@ let
 
   pkg = pkgs.limesurvey;
 
-  configType = with types; oneOf [ (attrsOf configType) str int bool ] // {
+  configType = with types; recursive (t: oneOf [ (attrsOf t) str int bool ]) // {
     description = "limesurvey config type (str, int, bool or attribute set thereof)";
   };
 
diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 9e5603e0edc3..fb414205020f 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -4,20 +4,18 @@ with lib;
 
 let
   cfg = config.services.traefik;
-  jsonValue = with types;
-    let
-      valueType = nullOr (oneOf [
-        bool
-        int
-        float
-        str
-        (lazyAttrsOf valueType)
-        (listOf valueType)
-      ]) // {
-        description = "JSON value";
-        emptyValue.value = { };
-      };
-    in valueType;
+  jsonValue = with types; recursive (t:
+    nullOr (oneOf [
+      bool
+      int
+      float
+      str
+      (lazyAttrsOf t)
+      (listOf t)
+    ])) // {
+      description = "JSON value";
+      emptyValue.value = { };
+    };
   dynamicConfigFile = if cfg.dynamicConfigFile == null then
     pkgs.runCommand "config.toml" {
       buildInputs = [ pkgs.remarshal ];
diff --git a/nixos/modules/services/web-servers/trafficserver/default.nix b/nixos/modules/services/web-servers/trafficserver/default.nix
index 17dece8746a1..6dd5ad712ffe 100644
--- a/nixos/modules/services/web-servers/trafficserver/default.nix
+++ b/nixos/modules/services/web-servers/trafficserver/default.nix
@@ -140,12 +140,9 @@ in
     };
 
     records = mkOption {
-      type = with types;
-        let valueType = (attrsOf (oneOf [ int float str valueType ])) // {
-          description = "Traffic Server records value";
-        };
-        in
-        valueType;
+      type = with types; recursive (t: attrsOf (oneOf [ int float str t ])) // {
+        description = "Traffic Server records value";
+      };
       default = { };
       example = { proxy.config.proxy_name = "my_server"; };
       description = lib.mdDoc ''
diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
index 510582feaae1..e7ad5f7a2350 100644
--- a/nixos/modules/services/web-servers/uwsgi.nix
+++ b/nixos/modules/services/web-servers/uwsgi.nix
@@ -90,25 +90,24 @@ in {
       };
 
       instance = mkOption {
-        type =  with types; let
-          valueType = nullOr (oneOf [
+        type =  with types; recursive (t:
+          nullOr (oneOf [
             bool
             int
             float
             str
-            (lazyAttrsOf valueType)
-            (listOf valueType)
+            (lazyAttrsOf t)
+            (listOf t)
             (mkOptionType {
               name = "function";
               description = "function";
               check = x: isFunction x;
               merge = mergeOneOption;
             })
-          ]) // {
-            description = "Json value or lambda";
+          ])) // {
+            description = "JSON value or lambda";
             emptyValue.value = {};
           };
-        in valueType;
         default = {
           type = "normal";
         };
diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 4a0578de09cb..3275ca4b25a8 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -231,7 +231,7 @@ in {
       scalar = oneOf [ bool int float str ]
         // { description = "scalar types"; };
 
-      libConfig = oneOf [ scalar (listOf libConfig) (attrsOf libConfig) ]
+      libConfig = recursive (t: oneOf [ scalar (listOf t) (attrsOf t) ])
         // { description = "libconfig type"; };
 
       topLevel = attrsOf libConfig
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 13aada3681f7..80260c0e728b 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -36,8 +36,8 @@ rec {
 
   json = {}: {
 
-    type = with lib.types; let
-      valueType = nullOr (oneOf [
+    type = with lib.types;
+      recursive (valueType: nullOr (oneOf [
         bool
         int
         float
@@ -45,10 +45,10 @@ rec {
         path
         (attrsOf valueType)
         (listOf valueType)
-      ]) // {
+      ])) // {
         description = "JSON value";
+        descriptionClass = "noun";
       };
-    in valueType;
 
     generate = name: value: pkgs.callPackage ({ runCommand, jq }: runCommand name {
       nativeBuildInputs = [ jq ];
@@ -70,8 +70,8 @@ rec {
       json2yaml "$valuePath" "$out"
     '') {};
 
-    type = with lib.types; let
-      valueType = nullOr (oneOf [
+    type = with lib.types;
+      recursive (valueType: nullOr (oneOf [
         bool
         int
         float
@@ -79,10 +79,10 @@ rec {
         path
         (attrsOf valueType)
         (listOf valueType)
-      ]) // {
+      ])) // {
         description = "YAML value";
+        descriptionClass = "noun";
       };
-    in valueType;
 
   };
 
@@ -106,6 +106,7 @@ rec {
         str
       ]) // {
         description = "INI atom (null, bool, int, float or string)";
+        descriptionClass = "noun";
       };
 
       iniAtom =
@@ -155,6 +156,7 @@ rec {
         str
       ]) // {
         description = "atom (null, bool, int, float or string)";
+        descriptionClass = "noun";
       };
 
       atom =
@@ -196,8 +198,8 @@ rec {
   };
 
   toml = {}: json {} // {
-    type = with lib.types; let
-      valueType = oneOf [
+    type = with lib.types;
+      recursive (valueType: oneOf [
         bool
         int
         float
@@ -205,10 +207,10 @@ rec {
         path
         (attrsOf valueType)
         (listOf valueType)
-      ] // {
+      ]) // {
         description = "TOML value";
+        descriptionClass = "noun";
       };
-    in valueType;
 
     generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
       nativeBuildInputs = [ remarshal ];
@@ -311,17 +313,18 @@ rec {
     in
     {
       type = with lib.types; let
-        valueType = nullOr
+        valueType = recursive (t: nullOr
           (oneOf [
             bool
             int
             float
             str
-            (attrsOf valueType)
-            (listOf valueType)
-          ]) // {
-          description = "Elixir value";
-        };
+            (attrsOf t)
+            (listOf t)
+          ])) // {
+            description = "Elixir value";
+            descriptionClass = "noun";
+          };
       in
       attrsOf (attrsOf (valueType));
 
@@ -376,6 +379,7 @@ rec {
             rawElixir = mkOptionType {
               name = "rawElixir";
               description = "raw elixir";
+              descriptionClass = "noun";
               check = isElixirType "raw";
             };
 
@@ -387,18 +391,21 @@ rec {
             atom = elixirOr (mkOptionType {
               name = "elixirAtom";
               description = "elixir atom";
+              descriptionClass = "noun";
               check = isElixirType "atom";
             });
 
             tuple = elixirOr (mkOptionType {
               name = "elixirTuple";
               description = "elixir tuple";
+              descriptionClass = "noun";
               check = isElixirType "tuple";
             });
 
             map = elixirOr (mkOptionType {
               name = "elixirMap";
               description = "elixir map";
+              descriptionClass = "noun";
               check = isElixirType "map";
             });
             # Wrap standard types, since anything in the Elixir configuration
