From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] wg-netmanager: add service
Date: Sat, 15 Jan 2022 22:07:42 +0000
Message-ID: <155149.patch.28966eed7fca@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/28966eed7fca004b5352a0d4c8d9879425e05fd7
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/wg-netmanager.nix     | 62 +++++++++++++++++++
 .../networking/wg-netmanager/default.nix      | 13 +---
 3 files changed, 65 insertions(+), 11 deletions(-)
 create mode 100644 nixos/modules/services/networking/wg-netmanager.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 73a61c4ca0e7..f0e372161be1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -906,6 +906,7 @@
   ./services/networking/vsftpd.nix
   ./services/networking/wasabibackend.nix
   ./services/networking/websockify.nix
+  ./services/networking/wg-netmanager.nix
   ./services/networking/wg-quick.nix
   ./services/networking/wireguard.nix
   ./services/networking/wpa_supplicant.nix
diff --git a/nixos/modules/services/networking/wg-netmanager.nix b/nixos/modules/services/networking/wg-netmanager.nix
new file mode 100644
index 000000000000..2db9f082cae1
--- /dev/null
+++ b/nixos/modules/services/networking/wg-netmanager.nix
@@ -0,0 +1,62 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.wg-netmanager;
+
+in
+{
+
+  ###### interface
+
+  options = {
+
+    services.wg-netmanager = {
+
+      enable = mkEnableOption "Wireguard network manager";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.wg-netmanager;
+        defaultText = literalExpression "pkgs.wg-netmanager";
+        description = ''
+          wg-netmanager derivation to use.
+        '';
+      };
+
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable (
+
+    systemd.services.wg-netmanager = {
+      description = "Wireguard network manager";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        ExecStart = "${pkgs.wg-netmanager}/bin/wg_netmanager -c ${configFile}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        ExecStop = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+
+        ReadWritePaths = [
+          "/tmp"  # wg-netmanager creates files in /tmp before deleting them after use
+        ];
+      unitConfig =  {
+        ConditionPathExists = "/etc/wg_netmanager/network.yaml";
+        ConditionPathExists = "/etc/wg_netmanager/peer.yaml";
+      };
+    };
+
+  );
+
+  meta = {
+    maintainers = with lib.maintainers; [ gin66 ];
+    # doc = ./wg-netmanager.xml;
+  };
+}
diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
index cea545f82672..4f66130c92df 100644
--- a/pkgs/tools/networking/wg-netmanager/default.nix
+++ b/pkgs/tools/networking/wg-netmanager/default.nix
@@ -1,9 +1,3 @@
-# Test compilation/test with:
-#   nix build -f ~/src/nixpkgs wg-netmanager
-#
-# Test execution with:
-#   nix-env -f ~/src/nixpkgs -iA wg-netmanager
-
 { lib, stdenv, fetchFromGitHub, rustPlatform, darwin }:
 
 rustPlatform.buildRustPackage rec {
@@ -22,11 +16,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
-  # Testing this project requires sudo, Docker and network access, etc.
-  doCheck = true;
-
-  # Test 01 tries to create a wireguard interface, which requires ip.
-  # No idea, how to include ip during testing
+  # Test 01 tries to create a wireguard interface, which requires sudo.
+  doCheck = false;
   checkFlags = "--test 02_";
 
   meta = with lib; {
