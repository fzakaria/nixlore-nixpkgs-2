From: "Jake Stanger" <mail@jstanger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/pterodactyl-daemon: init at 0.6.13
Date: Sun, 07 Jun 2020 17:22:43 +0000
Message-ID: <89753.patch.5d418c8b5f52@nixpkgs.nixlore.dev>
In-Reply-To: <89753@nixpkgs.nixlore.dev>
References: <89753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89753/commits/5d418c8b5f5261b025ea1b885e5be7dd12851dc1
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/games/pterodactyl-daemon.nix     | 81 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 nixos/modules/services/games/pterodactyl-daemon.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 671cda3c9985..5dd63a794822 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -336,6 +336,7 @@
   ./services/games/openarena.nix
   ./services/games/terraria.nix
   ./services/games/pterodactyl-panel.nix
+  ./services/games/pterodactyl-daemon.nix
   ./services/hardware/acpid.nix
   ./services/hardware/actkbd.nix
   ./services/hardware/bluetooth.nix
diff --git a/nixos/modules/services/games/pterodactyl-daemon.nix b/nixos/modules/services/games/pterodactyl-daemon.nix
new file mode 100644
index 000000000000..4917128504b1
--- /dev/null
+++ b/nixos/modules/services/games/pterodactyl-daemon.nix
@@ -0,0 +1,81 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+    name = "pterodactyl-daemon";
+    cfg = config.services.${name};
+    
+    daemonDir = cfg.dataDir + "/daemon";
+    daemonDataDir = cfg.dataDir + "/daemon-data";
+in
+{
+    options = {
+        services.${name} = {
+            enable = mkEnableOption ''
+                The server control and management daemon built specifically for Pterodactyl Panel
+            '';
+
+            dataDir = mkOption {
+                type = types.path;
+                default = "/var/lib/pterodactyl";
+                description = "
+                    The directory in which the daemon configs and data are stored.
+                
+                    This does not have to be the same as the panel directory.
+                ";
+            };
+
+            configFile = mkOption {
+                type = types.path;
+                description = "
+                    The JSON configuration file provided by the panel. 
+
+                    You have to add an configure a location and node inside the panel to obtain the configuration file.
+                ";
+            };
+        };
+    };
+
+    config = mkIf cfg.enable { 
+         systemd.services."${name}-setup" = {
+            wantedBy = [ "multi-user.target" ];
+            before = [ "${name}.service" ];
+            serviceConfig.Type = "oneshot";
+
+            script = ''
+                mkdir -p "${daemonDir}"/logs
+                mkdir -p "${daemonDir}"/config/{credentials/servers,eggs}
+                
+                mkdir -p "${daemonDataDir}"
+
+                cat "${cfg.configFile}" > "${daemonDir}/config/core.json"
+            '';
+         };
+
+        systemd.services.${name} = {
+            description = "The server control and management daemon built specifically for Pterodactyl Panel";
+            after = [ "docker.service" ] ;
+            wantedBy = [ "multi-user.target" ];
+
+            path = with pkgs; [ unzip gnutar ];
+
+            environment = {
+                DATA_DIR = daemonDir;
+            };
+
+            serviceConfig = {
+                WorkingDirectory = daemonDir;
+                LimitNOFILE = 4096;
+                PIDFile = "/var/run/wings/daemon.pid";
+                ExecStart = "${pkgs.nodejs}/bin/node ${pkgs.pterodactylDaemon}/lib/node_modules/pteronode/src/index.js";
+                Restart = "on-failure";
+                StartLimitInterval = 600;
+            };
+        };
+
+        networking.firewall.allowedTCPPorts = [ 80 8080 ];
+
+        virtualisation.docker.enable = true;
+    };
+}
\ No newline at end of file
