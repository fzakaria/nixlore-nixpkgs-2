From: "Jonathan Zielinski" <jozi@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/devpi-server: init
Date: Mon, 08 May 2023 14:46:56 +0000
Message-ID: <230696.patch.0c26ebe5e204@nixpkgs.nixlore.dev>
In-Reply-To: <230696@nixpkgs.nixlore.dev>
References: <230696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230696/commits/0c26ebe5e204966cd343298f678414a4225bd786
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/web-servers/devpi-server.nix     | 78 +++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/devpi-server.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 158762170714..c95de8fda729 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1253,6 +1253,7 @@
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/caddy/default.nix
   ./services/web-servers/darkhttpd.nix
+  ./services/web-servers/devpi-server.nix
   ./services/web-servers/fcgiwrap.nix
   ./services/web-servers/garage.nix
   ./services/web-servers/hitch/default.nix
diff --git a/nixos/modules/services/web-servers/devpi-server.nix b/nixos/modules/services/web-servers/devpi-server.nix
new file mode 100644
index 000000000000..e757546db372
--- /dev/null
+++ b/nixos/modules/services/web-servers/devpi-server.nix
@@ -0,0 +1,78 @@
+{ pkgs, lib, config, ... }:
+with lib;
+let
+  serviceName = "devpi-server";
+  cfg = config.services.${serviceName};
+  serverDir = "/var/lib/devpi";
+in {
+  options.services.devpi-server = {
+    enable = mkEnableOption (mdDoc "Devpi Server");
+
+    primaryUrl = mkOption {
+      type = types.str;
+      description = mdDoc "Url for the primary node. Required option for replica nodes.";
+    };
+
+    replica = mkOption {
+      type = types.bool;
+      default = false;
+      description = mdDoc ''
+        Run node as a replica.
+        Requires the secretFile option and the primaryUrl to be enabled.
+      '';
+    };
+
+    secretFile = mkOption {
+      type = types.str;
+      description = mdDoc ''
+        Path to a shared secret file used for synchronization,
+        Required for all nodes in a replica/primary setup.
+      '';
+    };
+
+    server.port = mkOption {
+      type = types.port;
+      default = 3141;
+      description = mdDoc "The port on which Devpi Server will listen.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services."${serviceName}" = {
+      enable = true;
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      after    = [ "network-online.target" ];
+      preStart = ''
+        if [ -f ${serverDir}/.nodeinfo ]; then
+          # already initialized the package index, exit gracefully
+          exit 0
+        fi
+        ${pkgs.devpi-server}/bin/devpi-init --serverdir ${serverDir} '' +
+        strings.optionalString cfg.replica
+        "--role=replica --master-url=${cfg.primaryUrl}";
+
+      serviceConfig = {
+        Restart = "always";
+        ExecStart = let
+          args = [
+            "--request-timeout=5"
+            "--serverdir=${serverDir}"
+            "--secretfile=\${CREDENTIALS_DIRECTORY}/devpi-secret-file"
+          ] ++
+          (if cfg.replica
+          then [
+             "--role=replica"
+             "--master-url=${cfg.primaryUrl}"
+           ]
+           else [ "--role=master" ]);
+        in
+          "${pkgs.devpi-server}/bin/devpi-server ${concatStringsSep " " args}";
+        DynamicUser = true;
+        StateDirectory = "devpi";
+        LoadCredential = [ "devpi-secret-file:${cfg.secretFile}" ];
+      };
+    };
+  };
+}
