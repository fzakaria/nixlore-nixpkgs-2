From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudflare-warp: init
Date: Sun, 10 Apr 2022 04:48:07 +0000
Message-ID: <168092.patch.31056db7aa19@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092/commits/31056db7aa192f56ebe68edfe037382e98efbd00
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/cloudflare-warp.nix   | 110 ++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 nixos/modules/services/networking/cloudflare-warp.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index db07d6312c42..bf1e9524249f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -765,6 +765,7 @@
   ./services/networking/charybdis.nix
   ./services/networking/cjdns.nix
   ./services/networking/cloudflare-dyndns.nix
+  ./services/networking/cloudflare-warp.nix
   ./services/networking/cntlm.nix
   ./services/networking/connman.nix
   ./services/networking/consul.nix
diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
new file mode 100644
index 000000000000..7fc24fc8e090
--- /dev/null
+++ b/nixos/modules/services/networking/cloudflare-warp.nix
@@ -0,0 +1,110 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.cloudflare-warp;
+
+in {
+  meta.maintainers = with maintainers; [ wolfangaukang ];
+
+  options = {
+    services.cloudflare-warp = {
+      enable = mkEnableOption (lib.mdDoc "cloudflare-warp, a service that replaces the connection between your device and the Internet with a modern, optimized, protocol");
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.cloudflare-warp;
+        defaultText = literalExpression "pkgs.cloudflare-warp";
+        description = lib.mdDoc "The package to use for Cloudflare Warp.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "warp";
+        description = lib.mdDoc "User account under which Cloudflare Warp runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "warp";
+        description = lib.mdDoc "Group under which Cloudflare Warp runs.";
+      };
+
+      certificate = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = lib.mdDoc ''
+          Path to the Cloudflare root certificate.  There is a download link in the docs [here](https://developers.cloudflare.com/cloudflare-one/connections/connect-devices/warp/install-cloudflare-cert/).
+        '';
+      };
+
+      udpPort = mkOption {
+        type = types.int;
+        default = 2408;
+        description = lib.mdDoc ''
+          The UDP port to open in the firewall.  Warp uses port 2408 by default, but fallback ports can be used if that conflicts with another service.  See the [firewall documentation](https://developers.cloudflare.com/cloudflare-one/connections/connect-devices/warp/deployment/firewall#warp-udp-ports) for the pre-configured available fallback ports.
+        '';
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Opens UDP port in the firewall.  See `udpPort` configuration option, and [firewall documentation](https://developers.cloudflare.com/cloudflare-one/connections/connect-devices/warp/deployment/firewall#warp-udp-ports).
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = with pkgs; [ cfg.package ];
+
+    security.pki = mkIf (cfg.certificate != null) {
+      certificateFiles = [ cfg.certificate ];
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedUDPPorts = [ cfg.udpPort ];
+    };
+
+    users.users = mkIf (cfg.user == "warp") {
+      warp = {
+        isSystemUser = true;
+        group = "warp";
+        description = "Cloudflare Warp user";
+        home = "/var/lib/cloudflare-warp";
+      };
+    };
+    users.groups = mkIf (cfg.group == "warp") {
+      warp = { };
+    };
+
+    systemd = {
+      packages = [ cfg.package ];
+      services.warp-svc = {
+        after = [ "network-online.target" "systemd-resolved.service" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          StateDirectory = "cloudflare-warp";
+          User = "warp";
+          Umask = "0077";
+          # Hardening
+          LockPersonality = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          ProtectControlGroups = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          # Leaving on strict activates warp on plus
+          ProtectSystem = "full";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+        };
+      };
+    };
+  };
+}
