From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/misskey: init
Date: Fri, 25 Feb 2022 15:58:07 +0000
Message-ID: <161855.patch.45105472b154@nixpkgs.nixlore.dev>
In-Reply-To: <161855@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855/commits/45105472b15459585ac6d384ac953b6056e335b5
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/misskey.nix | 69 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 nixos/modules/services/networking/misskey.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ff95d6500b9c..a0c455528e93 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -809,6 +809,7 @@
   ./services/networking/monero.nix
   ./services/networking/morty.nix
   ./services/networking/miredo.nix
+  ./services/networking/misskey.nix
   ./services/networking/mstpd.nix
   ./services/networking/mtprotoproxy.nix
   ./services/networking/mtr-exporter.nix
diff --git a/nixos/modules/services/networking/misskey.nix b/nixos/modules/services/networking/misskey.nix
new file mode 100644
index 000000000000..97176f3dd022
--- /dev/null
+++ b/nixos/modules/services/networking/misskey.nix
@@ -0,0 +1,69 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.misskey;
+
+  settingsFormat = pkgs.formats.yaml {};
+  configFile = settingsFormat.generate "misskey-config.yml" cfg.settings;
+in {
+  options = {
+    services.misskey = with lib; {
+      enable = mkEnableOption "misskey";
+
+      settings = mkOption {
+        type = settingsFormat.type;
+        default = {};
+        description = ''
+          Configuration for Misskey, see
+          <link xlink:href="https://github.com/misskey-dev/misskey/blob/develop/.config/example.yml"/>
+          for supported settings.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    documentation.enable = false;
+
+    systemd.services.misskey = {
+      after = [ "network-online.target" "postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        ${pkgs.envsubst}/bin/envsubst -i "${configFile}" > /run/misskey/default.yml
+        cd ${pkgs.misskey}/packages/backend
+        ./node_modules/.bin/typeorm migration:run
+      '';
+      serviceConfig = {
+        StateDirectory = "misskey";
+        StateDirectoryMode = "700";
+        RuntimeDirectory = "misskey";
+        RuntimeDirectoryMode = "700";
+        ExecStart = "${pkgs.nodejs}/bin/node --experimental-json-modules ${pkgs.misskey}/packages/backend/built/index.js";
+        TimeoutSec = 60;
+
+        # implies RemoveIPC=, PrivateTmp=, NoNewPrivileges=, RestrictSUIDSGID=,
+        # ProtectSystem=strict, ProtectHome=read-only
+        DynamicUser = true;
+        LockPersonality = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectProc = "invisible";
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_NETLINK";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service";
+        UMask = "0077";
+      };
+      environment.NODE_ENV = "production";
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ yuka ];
+}
