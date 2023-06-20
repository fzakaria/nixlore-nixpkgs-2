From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-firmware: make wirelessRegulatoryDatabase default clearer
Date: Tue, 20 Jun 2023 20:02:18 +0000
Message-ID: <238816.patch.dc26ee6eaee6@nixpkgs.nixlore.dev>
In-Reply-To: <238816@nixpkgs.nixlore.dev>
References: <238816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238816/commits/dc26ee6eaee680260cfd1918e24e0f9cccb7c2c6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/all-firmware.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 75247286368b..1088be5265b4 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -14,10 +14,7 @@ in {
     (mkRenamedOptionModule [ "networking" "enableRTL8192cFirmware" ] [ "hardware" "enableRedistributableFirmware" ])
   ];
 
-  ###### interface
-
   options = {
-
     hardware.enableAllFirmware = mkOption {
       default = false;
       type = types.bool;
@@ -27,7 +24,7 @@ in {
     };
 
     hardware.enableRedistributableFirmware = mkOption {
-      default = config.hardware.enableAllFirmware;
+      default = cfg.enableAllFirmware;
       defaultText = lib.literalExpression "config.hardware.enableAllFirmware";
       type = types.bool;
       description = lib.mdDoc ''
@@ -36,7 +33,8 @@ in {
     };
 
     hardware.wirelessRegulatoryDatabase = mkOption {
-      default = false;
+      default = cfg.enableAllFirmware || cfg.enableRedistributableFirmware;
+      defaultText = lib.literalExpression "config.hardware.enableAllFirmware || config.hardware.enableRedistributableFirmware";
       type = types.bool;
       description = lib.mdDoc ''
         Load the wireless regulatory database at boot.
@@ -45,9 +43,6 @@ in {
 
   };
 
-
-  ###### implementation
-
   config = mkMerge [
     (mkIf (cfg.enableAllFirmware || cfg.enableRedistributableFirmware) {
       hardware.firmware = with pkgs; [
@@ -66,7 +61,6 @@ in {
         ++ optionals (versionOlder config.boot.kernelPackages.kernel.version "4.13") [
         rtl8723bs-firmware
       ];
-      hardware.wirelessRegulatoryDatabase = true;
     })
     (mkIf cfg.enableAllFirmware {
       assertions = [{
