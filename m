From: "Antoine Martin" <antoine@alarsyo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wakeonwlan: init WoWLAN service
Date: Sat, 21 Aug 2021 10:47:02 +0000
Message-ID: <135063.patch.82f480894b2c@nixpkgs.nixlore.dev>
In-Reply-To: <135063@nixpkgs.nixlore.dev>
References: <135063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135063/commits/82f480894b2c4727c38dd953211ce746f7d0a2f0
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/wakeonwlan.nix        | 65 +++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 nixos/modules/services/networking/wakeonwlan.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dcd9bb8aff1d..7310087c8933 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -935,6 +935,7 @@
   ./services/video/rtsp-simple-server.nix
   ./services/networking/v2ray.nix
   ./services/networking/vsftpd.nix
+  ./services/networking/wakeonwlan.nix
   ./services/networking/wasabibackend.nix
   ./services/networking/websockify.nix
   ./services/networking/wg-netmanager.nix
diff --git a/nixos/modules/services/networking/wakeonwlan.nix b/nixos/modules/services/networking/wakeonwlan.nix
new file mode 100644
index 000000000000..7ec870383367
--- /dev/null
+++ b/nixos/modules/services/networking/wakeonwlan.nix
@@ -0,0 +1,65 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.wakeonwlan;
+
+  mkWowlanService = name: cfg:
+    nameValuePair "wowlan-${name}" {
+      description = "Enable WoWLAN for interface ${name}";
+      requires = [ "network.target" ];
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+      };
+      script = ''
+        ${pkgs.iw}/bin/iw phy ${name} wowlan enable ${concatStringsSep " " cfg.methods}
+      '';
+    };
+in
+{
+  options.services.wakeonwlan.interfaces = mkOption {
+    default = { };
+    description = ''
+      Wireless interfaces where you want to enable WoWLAN. You can list
+      available interfaces with <code>iw dev</code>.
+    '';
+    example = literalExample ''
+      {
+        phy0.methods = [
+          "magic-packet"
+          "disconnect"
+          "gtk-rekey-failure"
+          "eap-identity-request"
+          "rfkill-release"
+        ];
+        phy2.methods = [ "any" ];
+      }
+    '';
+    type = types.attrsOf (
+      types.submodule {
+        options = {
+          methods = mkOption {
+            type = types.listOf (types.enum [
+              "4way-handshake"
+              "any"
+              "disconnect"
+              "eap-identity-request"
+              "gtk-rekey-failure"
+              "magic-packet"
+              "rfkill-release"
+            ]);
+            description = "Wake-On-WiFiLan methods for this interface.";
+          };
+        };
+      }
+    );
+  };
+
+  config = mkIf (cfg.interfaces != {}) {
+    systemd.services = mapAttrs' mkWowlanService cfg.interfaces;
+  };
+}
+
