From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: init
Date: Sat, 15 Jul 2023 10:05:01 +0000
Message-ID: <243550.r1531329410@nixpkgs.nixlore.dev>
In-Reply-To: <243550@nixpkgs.nixlore.dev>
References: <243550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243550#pullrequestreview-1531329410
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How about the following instead?
```patch
diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
index c5776c27051..73e685f99a8 100644
--- a/nixos/modules/services/matrix/matrix-sliding-sync.nix
+++ b/nixos/modules/services/matrix/matrix-sliding-sync.nix
@@ -5,58 +5,88 @@ let
 in
 {
   options.services.matrix-synapse.sliding-sync = {
-    enable = lib.mkEnableOption (lib.mdDoc "Sliding Sync Proxy");
+    enable = lib.mkEnableOption (lib.mdDoc "sliding sync");
 
     package = lib.mkPackageOption pkgs "matrix-sliding-sync" { };
 
-    listenAddress = lib.mkOption {
-      type = lib.types.str;
-      default = "127.0.0.1";
-      description = "The address sliding sync proxy should listen.";
-    };
-
-    port = lib.mkOption {
-      type = lib.types.port;
-      default = 8449;
-      description = lib.mdDoc ''
-        The port under which the sliding sync proxy should listen.
+    settings = lib.mkOption {
+      description = ''
+        Free-form environment variables passed to the sliding sync proxy.
+        Refer to <https://github.com/matrix-org/sliding-sync#setup> for
+        all supported values.
       '';
+      type = lib.types.submodule {
+        freeformType = with lib.types; attrsOf str;
+        options = {
+          SYNCV3_SERVER = lib.mkOption {
+            type = lib.types.str;
+            description = lib.mdDoc ''
+              The destination homeserver to talk to (CS API HTTPS URL)
+              e.g `https://matrix-client.matrix.org` (not including `/_matrix/`).
+            '';
+          };
+
+          SYNCV3_DB = lib.mkOption {
+            type = lib.types.str;
+            default = "postgresql:///matrix-sliding-sync?host=/run/postgresql";
+            description = lib.mdDoc ''
+              The postgres connection string.
+              Refer to <https://www.postgresql.org/docs/current/libpq-connect.html#LIBPQ-CONNSTRING>.
+            '';
+          };
+
+          SYNCV3_BINDADDR = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1:8009";
+            example = "[::]:8008";
+            description = lib.mdDoc "The interface and port to listen on.";
+          };
+
+          SYNCV3_LOG_LEVEL = lib.mkOption {
+            type = lib.types.enum [ "trace" "debug" "info" "warn" "error" "fatal" ];
+            default = "info";
+            description = lib.mdDoc "The level of verbosity for messages logged.";
+          };
+        };
+      };
+      default = { };
     };
 
+    createDatabase = lib.mkEnableOption
+      (lib.mdDoc "{option}`services.postgres` and create the necessary database")
+      // { default = true; };
+
     environmentFile = lib.mkOption {
       type = lib.types.str;
       description = lib.mdDoc ''
         Environment file as defined in {manpage}`systemd.exec(5)`.
 
-        This must contain the `SYNCV3_SECRET` variable which should
-        be generated with ``openssl rand -hex 32``.
+        This must contain the {env}`SYNCV3_SECRET` variable which should
+        be generated with {command}`openssl rand -hex 32`.
       '';
     };
   };
 
   config = lib.mkIf cfg.enable {
-    services.postgresql = {
+    services.postgresql = lib.optionalAttrs cfg.createDatabase {
+      enable = lib.mkDefault true;
       ensureDatabases = [ "matrix-sliding-sync" ];
-      ensureUsers = [ rec {
+      ensureUsers = [rec {
         name = "matrix-sliding-sync";
         ensurePermissions."DATABASE \"${name}\"" = "ALL PRIVILEGES";
-      } ];
+      }];
     };
 
     systemd.services.matrix-sliding-sync = {
-      after = [ "matrix-synapse.service" "postgresql.service" ];
+      after = lib.optional cfg.createDatabase "postgresql.service";
       wantedBy = [ "multi-user.target" ];
+      environment = cfg.settings;
       serviceConfig = {
         DynamicUser = true;
         StateDirectory = "matrix-sliding-sync";
-        WorkingDirectory = "/var/lib/matrix-sliding-sync";
-        Environment = [
-          "SYNCV3_SERVER=${config.services.matrix-synapse.settings.public_baseurl}"
-          "SYNCV3_DB=postgresql:///matrix-sliding-sync?host=/run/postgresql"
-          "SYNCV3_BINDADDR=${cfg.listenAddress}:${toString cfg.port}"
-        ];
+        WorkingDirectory = "%S/matrix-sliding-sync";
         EnvironmentFile = cfg.environmentFile;
-        ExecStart = "${cfg.package}/bin/syncv3";
+        ExecStart = lib.getExe cfg.package;
       };
     };
   };
```
