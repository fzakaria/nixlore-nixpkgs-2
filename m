From: "Ari Lotter" <arilotter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/asphyxia-core: init
Date: Thu, 17 Nov 2022 02:06:49 +0000
Message-ID: <201579.patch.e5228a210cf0@nixpkgs.nixlore.dev>
In-Reply-To: <201579@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579/commits/e5228a210cf0c02474ee2674db6e0d11f42f4c38
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/games/asphyxia-core.nix  | 143 ++++++++++++++++++
 1 file changed, 143 insertions(+)
 create mode 100644 nixos/modules/services/games/asphyxia-core.nix

diff --git a/nixos/modules/services/games/asphyxia-core.nix b/nixos/modules/services/games/asphyxia-core.nix
new file mode 100644
index 000000000000..b2e717fa6872
--- /dev/null
+++ b/nixos/modules/services/games/asphyxia-core.nix
@@ -0,0 +1,143 @@
+{ config, lib, options, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.asphyxia-core;
+  configAsIni = generators.toINIWithGlobalSection {} {
+    globalSection = {
+      port = cfg.port;
+      bind = cfg.bind;
+      ping_ip = cfg.pingIp;
+      matching_port = cfg.matchingPort;
+      allow_register = cfg.allowRegister;
+      maintenance_mode = cfg.maintenanceMode;
+      enable_paseli = cfg.enablePaseli;
+    };
+    sections = {};
+  };
+
+  configIniFile = pkgs.writeText "config.ini" configAsIni;
+
+  configDir = pkgs.runCommand "createConfigDir" {} ''
+    mkdir -p $out
+    ln -s ${configIniFile} $out/config.ini
+    ln -s ${corePlugins} $out/plugins
+  '';
+
+  corePlugins = pkgs.fetchgit {
+    url = "https://github.com/asphyxia-core/plugins";
+    rev = "81630a86a299fd278b86b04dd94ece0b36525b2f";
+    sha256 = "sha256-HNtVzlnGbOqXWVbyRqV4sJWOGk9srARPx7vAjmAh4QY=";
+  };
+in
+{
+  options = {
+    services.asphyxia-core = {
+      enable = mkEnableOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          If enabled, starts an Asphyxia-core server.
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 8083;
+        description = lib.mdDoc ''
+          Specifies the port to listen on.
+        '';
+      };
+
+      matchingPort = mkOption {
+        type = types.port;
+        default = 5700;
+        description = lib.mdDoc ''
+          Specifies the matching port to listen on for multiplayer sessions.
+        '';
+      };
+
+      bind = mkOption {
+        type = types.str;
+        default = "localhost";
+        description = lib.mdDoc ''
+          Sets the hostname or IP address to bind to.
+        '';
+      };
+
+      pingIp = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = lib.mdDoc ''
+          An ICMP pingable target to make your games think they are online.
+        '';
+      };
+
+      allowRegister = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          Whether to allow user registration.
+        '';
+      };
+
+      enablePaseli = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          Whether to enable Paseli.
+        '';
+      };
+
+      maintenanceMode = mkEnableOption "the maintenance mode";
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to automatically open ports in the firewall.
+        '';
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.asphyxia-core;
+        description = lib.mdDoc ''
+          Asphyxia package to use.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.asphyxia = {
+      description = "Asphyxia Server Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        Restart = "always";
+        DynamicUser = true;
+        StateDirectory="asphyxia-core";
+        WorkingDirectory="${dirOf configIniFile}";
+        ExecStart="exec -a ${configDir}/asphyxia-core ${cfg.package}/bin/asphyxia-core -d /var/lib/asphyxia-core";
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" "AF_NETLINK" ];
+        RestrictRealtime = true;
+        RestrictNamespaces = true;
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port cfg.matchingPort ];
+    };
+  };
+}
