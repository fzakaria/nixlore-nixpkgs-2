From: "Miroslav Kravec" <kravec.miroslav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/openvpn3: add client.enable option
Date: Thu, 05 May 2022 16:10:18 +0000
Message-ID: <171678.patch.d5158341e3ec@nixpkgs.nixlore.dev>
In-Reply-To: <171678@nixpkgs.nixlore.dev>
References: <171678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171678/commits/d5158341e3ec25446c2a5632e7a289390d152924
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/openvpn3.nix  | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 nixos/modules/services/networking/openvpn3.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9d9f2e9057cc..58efee597cf4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -860,6 +860,7 @@
   ./services/networking/onedrive.nix
   ./services/networking/openconnect.nix
   ./services/networking/openvpn.nix
+  ./services/networking/openvpn3.nix
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
   ./services/networking/pdnsd.nix
diff --git a/nixos/modules/services/networking/openvpn3.nix b/nixos/modules/services/networking/openvpn3.nix
new file mode 100644
index 000000000000..25928d212bac
--- /dev/null
+++ b/nixos/modules/services/networking/openvpn3.nix
@@ -0,0 +1,34 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.openvpn3;
+in
+{
+  ###### interface
+
+  options.services.openvpn3.client = {
+    enable = mkEnableOption "Enable openvpn3 client.";
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.client.enable {
+    services.dbus.packages = [
+      pkgs.openvpn3
+    ];
+
+    users.users.openvpn = {
+      isSystemUser = true;
+      group = "openvpn";
+    };
+
+    users.groups.openvpn = {};
+
+    environment.systemPackages = with pkgs; [
+      openvpn3
+    ];
+  };
+
+}
