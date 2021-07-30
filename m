From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] Added additional options for nordvpn module
Date: Fri, 30 Jul 2021 15:26:00 +0000
Message-ID: <132082.patch.c598f98d14ce@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/c598f98d14cea13798b0e7d2815213d4112307c4
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 67 ++++++++++++++++++-
 1 file changed, 66 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 4f58a9289b3b..50413a5c86b8 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -6,7 +6,51 @@ let
   cfg = config.services.nordvpn;
   package = pkgs.nordvpn;
 in {
-  options.services.nordvpn.enable = mkEnableOption "nordvpn";
+  options.services.nordvpn = {
+    enable = mkEnableOption "nordvpn";
+
+    connect = {
+      technology = mkOption {
+        type = types.str;
+        default = "OpenVPN";
+        description = ''
+          Technology to use in NordVPN , two possible option are 'OpenVPN' and 'NordLynx'
+        '';
+      };
+
+      autoconnect = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Autoconnect to NordVPN using NixOS options
+        '';
+      };
+
+      username = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          Username to use during NordVPN login
+        '';
+      };
+
+      passwordFile = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          Password file to use during NordVPN login
+        '';
+      };
+
+      connectLocation = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          Connection location for NordVPN , it can be country code, location, etc
+        '';
+      };
+    };
+  };
 
   config = mkIf cfg.enable {
     boot.kernelModules = [ "tun" ];
@@ -37,6 +81,27 @@ in {
       };
     };
 
+    systemd.services.nordvpnd-login = mkIf cfg.connect.autoconnect {
+      wantedBy = [ "default.target" ];
+      after = [ "nordvpnd.service" ];
+
+      path = [
+        cfg.package
+      ];
+
+      script = ''
+        nordvpn disconnect
+        nordvpn set technology ${cfg.connect.technology}
+        nordvpn logout
+        nordvpn login --username ${cfg.connect.username} --password "$(cat ${cfg.connect.passwordFile})"
+        nordvpn connect "${cfg.connect.connectLocation}"
+      '';
+
+      serviceConfig = {
+        Type = "oneshot";
+      };
+    };
+
     environment.systemPackages = [ package ];
   };
 }
