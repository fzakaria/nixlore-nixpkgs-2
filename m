From: "David Wilemski" <david@wilemski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/loki: Add optional environment file configuration
Date: Tue, 15 Feb 2022 03:42:11 +0000
Message-ID: <160090.patch.753cdef72ae1@nixpkgs.nixlore.dev>
In-Reply-To: <160090@nixpkgs.nixlore.dev>
References: <160090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160090/commits/753cdef72ae1b7acfcf1c48cb2589c858e9e35b8
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loki has a flag, -config.expand-env, which will expand values in the
config file from environment variables at runtime. This is useful for
keeping secrets out of config, however there was no easy way to inject
those environment variables. This adds support for doing so using
systemd's EnvironmentFile support.
---
 nixos/modules/services/monitoring/loki.nix | 40 +++++++++++++++-------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
index ebac70c30c22..39eefd6d6d58 100644
--- a/nixos/modules/services/monitoring/loki.nix
+++ b/nixos/modules/services/monitoring/loki.nix
@@ -1,7 +1,7 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib) escapeShellArgs mkEnableOption mkIf mkOption types;
+  inherit (lib) escapeShellArgs mkEnableOption mkIf mkMerge mkOption types;
 
   cfg = config.services.loki;
 
@@ -54,6 +54,15 @@ in {
       '';
     };
 
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Specify a file containing environment variables to set when running Loki.
+      '';
+    };
+
+
     extraFlags = mkOption {
       type = types.listOf types.str;
       default = [];
@@ -97,18 +106,23 @@ in {
         conf = if cfg.configFile == null
                then prettyJSON cfg.configuration
                else cfg.configFile;
-      in
-      {
-        ExecStart = "${pkgs.grafana-loki}/bin/loki --config.file=${conf} ${escapeShellArgs cfg.extraFlags}";
-        User = cfg.user;
-        Restart = "always";
-        PrivateTmp = true;
-        ProtectHome = true;
-        ProtectSystem = "full";
-        DevicePolicy = "closed";
-        NoNewPrivileges = true;
-        WorkingDirectory = cfg.dataDir;
-      };
+      in mkMerge [
+        {
+          ExecStart = "${pkgs.grafana-loki}/bin/loki --config.file=${conf} ${escapeShellArgs cfg.extraFlags}";
+          User = cfg.user;
+          Restart = "always";
+          PrivateTmp = true;
+          ProtectHome = true;
+          ProtectSystem = "full";
+          DevicePolicy = "closed";
+          NoNewPrivileges = true;
+          WorkingDirectory = cfg.dataDir;
+        }
+
+        (mkIf (cfg.environmentFile != null) {
+          EnvironmentFile = cfg.environmentFile;
+        })
+      ];
     };
   };
 }
