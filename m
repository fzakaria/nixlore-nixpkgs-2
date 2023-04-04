From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ngixn: adding advanced access logs configuration
Date: Tue, 04 Apr 2023 13:28:55 +0000
Message-ID: <224654.patch.7cbc3a7613d9@nixpkgs.nixlore.dev>
In-Reply-To: <224654@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654/commits/7cbc3a7613d9d9598b3dddf59bb19d79633763b2
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 65 +++++++++++++++++++
 .../web-servers/nginx/location-options.nix    | 46 +++++++++++++
 .../web-servers/nginx/vhost-options.nix       | 46 +++++++++++++
 3 files changed, 157 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index f2cf7a28b118..5a9cc9f1ea9d 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -111,6 +111,20 @@ let
     }
   ''));
 
+  accessLogString = { file, format, buffer, gzip, flush, off ? [], ... }:
+    (if off then "
+      access_log off;"
+    else "
+      access_log "
+        + optionalString (file != null) "${file} "
+        + optionalString (buffer != null || gzip != null || (buffer != null && flush != null)) "${format} "
+        + optionalString (buffer != null) "buffer=${buffer} "
+        + optionalString (gzip == 1) "gzip "
+        + optionalString (gzip != 1 && gzip != null) "gzip=${toString gzip} "
+        + optionalString (buffer != null && flush != null) "flush=${flush} "
+        + ";"
+      );
+
   commonHttpConfig = ''
       # Load mime types.
       include ${cfg.defaultMimeTypes};
@@ -249,6 +263,8 @@ let
                                           max_size=${cfg.proxyCache.maxSize};
       ''}
 
+      ${concatMapStringsSep "\n" accessLogString cfg.accessLogs}
+
       ${cfg.commonHttpConfig}
 
       ${vhosts}
@@ -400,6 +416,8 @@ let
 
           ${mkBasicAuth vhostName vhost}
 
+          ${concatMapStringsSep "\n" accessLogString vhost.accessLogs}
+
           ${mkLocations vhost.locations}
 
           ${vhost.extraConfig}
@@ -429,6 +447,7 @@ let
       ${optionalString (config.root != null) "root ${config.root};"}
       ${optionalString (config.alias != null) "alias ${config.alias};"}
       ${optionalString (config.return != null) "return ${config.return};"}
+      ${concatMapStringsSep "\n" accessLogString config.accessLogs}
       ${config.extraConfig}
       ${optionalString (config.proxyPass != null && config.recommendedProxySettings) "include ${recommendedProxyConfig};"}
       ${mkBasicAuth "sublocation" config}
@@ -954,6 +973,52 @@ in
         '';
       };
 
+      accessLogs = mkOption {
+        type = with types; listOf (submodule { options = {
+          file = mkOption {
+            type = types.nullOr types.path;
+            default = null;
+            description = lib.mdDoc "Set the file for a log write.";
+          };
+          format = mkOption {
+            type = str;
+            default = "combined";
+            description = lib.mdDoc "Set the format for a log write.";
+          };
+          buffer = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = lib.mdDoc "Set the buffer size for a log write.";
+          };
+          gzip = mkOption {
+            type = types.nullOr types.int;
+            default = null;
+            description = lib.mdDoc "Set the compression level for a log write.";
+          };
+          flush = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = lib.mdDoc "Set the flush time for a log write.";
+          };
+          off = mkOption {
+            type = bool;
+            default = false;
+            description = lib.mdDoc "Cancels all access_log directives on the current level.";
+          };
+        }; });
+        default = [];
+        description = lib.mdDoc ''
+          Sets the path, format, and configuration for a buffered log write.
+          Several logs can be specified on the same configuration level.
+          If either the buffer or gzip parameter is used, writes to log will be buffered.
+          If the gzip parameter is used, then the buffered data will be compressed before
+          writing to the file. The compression level can be set between 1 (fastest,
+          less compression) and 9 (slowest, best compression).
+          By default, the buffer size is equal to 64K bytes, and the compression
+          level is set to 1.
+        '';
+      };
+
       virtualHosts = mkOption {
         type = types.attrsOf (types.submodule (import ./vhost-options.nix {
           inherit config lib;
diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index 2728852058ea..bc8b0bb05cd8 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -111,6 +111,52 @@ with lib;
       '';
     };
 
+    accessLogs = mkOption {
+      type = with types; listOf (submodule { options = {
+        file = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = lib.mdDoc "Set the file for a log write.";
+        };
+        format = mkOption {
+          type = str;
+          default = "combined";
+          description = lib.mdDoc "Set the format for a log write.";
+        };
+        buffer = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = lib.mdDoc "Set the buffer size for a log write.";
+        };
+        gzip = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = lib.mdDoc "Set the compression level for a log write.";
+        };
+        flush = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = lib.mdDoc "Set the flush time for a log write.";
+        };
+        off = mkOption {
+          type = bool;
+          default = false;
+          description = lib.mdDoc "Cancels all access_log directives on the current level.";
+        };
+      }; });
+      default = [];
+      description = lib.mdDoc ''
+        Sets the path, format, and configuration for a buffered log write.
+        Several logs can be specified on the same configuration level.
+        If either the buffer or gzip parameter is used, writes to log will be buffered.
+        If the gzip parameter is used, then the buffered data will be compressed before
+        writing to the file. The compression level can be set between 1 (fastest,
+        less compression) and 9 (slowest, best compression).
+        By default, the buffer size is equal to 64K bytes, and the compression
+        level is set to 1.
+      '';
+    };
+
     extraConfig = mkOption {
       type = types.lines;
       default = "";
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 5b33694cf2da..da0c0fc10fb6 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -313,6 +313,52 @@ with lib;
       '';
     };
 
+    accessLogs = mkOption {
+      type = with types; listOf (submodule { options = {
+        file = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = lib.mdDoc "Set the file for a log write.";
+        };
+        format = mkOption {
+          type = str;
+          default = "combined";
+          description = lib.mdDoc "Set the format for a log write.";
+        };
+        buffer = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = lib.mdDoc "Set the buffer size for a log write.";
+        };
+        gzip = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = lib.mdDoc "Set the compression level for a log write.";
+        };
+        flush = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = lib.mdDoc "Set the flush time for a log write.";
+        };
+        off = mkOption {
+          type = bool;
+          default = false;
+          description = lib.mdDoc "Cancels all access_log directives on the current level.";
+        };
+      }; });
+      default = [];
+      description = lib.mdDoc ''
+        Sets the path, format, and configuration for a buffered log write.
+        Several logs can be specified on the same configuration level.
+        If either the buffer or gzip parameter is used, writes to log will be buffered.
+        If the gzip parameter is used, then the buffered data will be compressed before
+        writing to the file. The compression level can be set between 1 (fastest,
+        less compression) and 9 (slowest, best compression).
+        By default, the buffer size is equal to 64K bytes, and the compression
+        level is set to 1.
+      '';
+    };
+
     locations = mkOption {
       type = types.attrsOf (types.submodule (import ./location-options.nix {
         inherit lib config;
