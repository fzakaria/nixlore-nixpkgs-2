From: "Oleksandr Chupryna" <ochupryna@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/twingate: init module
Date: Tue, 06 Dec 2022 17:39:21 +0000
Message-ID: <204831.patch.186d9c11c830@nixpkgs.nixlore.dev>
In-Reply-To: <204831@nixpkgs.nixlore.dev>
References: <204831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204831/commits/186d9c11c8300c8ac3c1a1c7d002ecb292c94d15
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acf17b3b4b2d42707078a6aedf9e3822b30fb7a9)
---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/twingate.nix  | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/modules/services/networking/twingate.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0beaf5a85a1c..f4e59c29b86d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -983,6 +983,7 @@
   ./services/networking/tox-node.nix
   ./services/networking/toxvpn.nix
   ./services/networking/tvheadend.nix
+  ./services/networking/twingate.nix
   ./services/networking/ucarp.nix
   ./services/networking/unbound.nix
   ./services/networking/unifi.nix
diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
new file mode 100644
index 000000000000..17140bffd218
--- /dev/null
+++ b/nixos/modules/services/networking/twingate.nix
@@ -0,0 +1,28 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.twingate;
+
+in {
+
+  options.services.twingate = {
+    enable = mkEnableOption (lib.mdDoc "Twingate Client daemon");
+  };
+
+  config = mkIf cfg.enable {
+
+    networking.firewall.checkReversePath = lib.mkDefault false;
+    networking.networkmanager.enable = true;
+
+    environment.systemPackages = [ pkgs.twingate ]; # for the CLI
+    systemd.packages = [ pkgs.twingate ];
+
+    systemd.services.twingate.preStart = ''
+      cp -r -n ${pkgs.twingate}/etc/twingate/. /etc/twingate/
+    '';
+
+    systemd.services.twingate.wantedBy = [ "multi-user.target" ];
+  };
+}
