From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ngixn: adding advanced error logs configuration
Date: Tue, 04 Apr 2023 13:28:56 +0000
Message-ID: <224654.patch.c53c3948e3ce@nixpkgs.nixlore.dev>
In-Reply-To: <224654@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654/commits/c53c3948e3cee1006cb7d313c9dbbab68f76e25b
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 39 +++++++++++++++++++
 .../web-servers/nginx/location-options.nix    | 26 +++++++++++++
 .../web-servers/nginx/vhost-options.nix       | 26 +++++++++++++
 3 files changed, 91 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 5a9cc9f1ea9d..fd4085cb95f8 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -125,6 +125,16 @@ let
         + ";"
       );
 
+  errorLogString = { file, logLevel, stderr ? [], ... }:
+    (if stderr then "
+      error_log stderr;"
+    else "
+      error_log "
+        + optionalString (file != null) "${file} "
+        + optionalString (logLevel != "error") "${logLevel}"
+        + ";"
+    );
+
   commonHttpConfig = ''
       # Load mime types.
       include ${cfg.defaultMimeTypes};
@@ -264,6 +274,7 @@ let
       ''}
 
       ${concatMapStringsSep "\n" accessLogString cfg.accessLogs}
+      ${concatMapStringsSep "\n" errorLogString cfg.errorLogs}
 
       ${cfg.commonHttpConfig}
 
@@ -417,6 +428,7 @@ let
           ${mkBasicAuth vhostName vhost}
 
           ${concatMapStringsSep "\n" accessLogString vhost.accessLogs}
+          ${concatMapStringsSep "\n" errorLogString vhost.errorLogs}
 
           ${mkLocations vhost.locations}
 
@@ -448,6 +460,7 @@ let
       ${optionalString (config.alias != null) "alias ${config.alias};"}
       ${optionalString (config.return != null) "return ${config.return};"}
       ${concatMapStringsSep "\n" accessLogString config.accessLogs}
+      ${concatMapStringsSep "\n" errorLogString config.errorLogs}
       ${config.extraConfig}
       ${optionalString (config.proxyPass != null && config.recommendedProxySettings) "include ${recommendedProxyConfig};"}
       ${mkBasicAuth "sublocation" config}
@@ -1019,6 +1032,32 @@ in
         '';
       };
 
+      errorLogs = mkOption {
+        type = with types; listOf (submodule { options = {
+          file = mkOption {
+            type = types.nullOr types.path;
+            default = null;
+            description = lib.mdDoc "Set the file for a log write.";
+          };
+          logLevel = mkOption {
+            type = types.enum [ "debug" "info" "notice" "warn" "error" "crit" "alert" "emerg" ];
+            default = "error";
+            description = lib.mdDoc "Set the level for a log write.";
+          };
+          stderr = mkOption {
+            type = bool;
+            default = false;
+            description = lib.mdDoc "Selects the standard error file.";
+          };
+        }; });
+        default = [];
+        description = lib.mdDoc ''
+          Configures logging. Several logs can be specified on the same configuration level.
+          The second parameter determines the level of logging.
+          If this parameter is omitted then `error` is used.
+        '';
+      };
+
       virtualHosts = mkOption {
         type = types.attrsOf (types.submodule (import ./vhost-options.nix {
           inherit config lib;
diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index bc8b0bb05cd8..01e76293a202 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -157,6 +157,32 @@ with lib;
       '';
     };
 
+    errorLogs = mkOption {
+      type = with types; listOf (submodule { options = {
+        file = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = lib.mdDoc "Set the file for a log write.";
+        };
+        logLevel = mkOption {
+          type = types.enum [ "debug" "info" "notice" "warn" "error" "crit" "alert" "emerg" ];
+          default = "error";
+          description = lib.mdDoc "Set the level for a log write.";
+        };
+        stderr = mkOption {
+          type = bool;
+          default = false;
+          description = lib.mdDoc "Selects the standard error file.";
+        };
+      }; });
+      default = [];
+      description = lib.mdDoc ''
+        Configures logging. Several logs can be specified on the same configuration level.
+        The second parameter determines the level of logging.
+        If this parameter is omitted then `error` is used.
+      '';
+    };
+
     extraConfig = mkOption {
       type = types.lines;
       default = "";
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index da0c0fc10fb6..c5b8c9a65ab2 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -359,6 +359,32 @@ with lib;
       '';
     };
 
+    errorLogs = mkOption {
+      type = with types; listOf (submodule { options = {
+        file = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = lib.mdDoc "Set the file for a log write.";
+        };
+        logLevel = mkOption {
+          type = types.enum [ "debug" "info" "notice" "warn" "error" "crit" "alert" "emerg" ];
+          default = "error";
+          description = lib.mdDoc "Set the level for a log write.";
+        };
+        stderr = mkOption {
+          type = bool;
+          default = false;
+          description = lib.mdDoc "Selects the standard error file.";
+        };
+      }; });
+      default = [];
+      description = lib.mdDoc ''
+        Configures logging. Several logs can be specified on the same configuration level.
+        The second parameter determines the level of logging.
+        If this parameter is omitted then `error` is used.
+      '';
+    };
+
     locations = mkOption {
       type = types.attrsOf (types.submodule (import ./location-options.nix {
         inherit lib config;
