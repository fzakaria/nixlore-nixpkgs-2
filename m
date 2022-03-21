From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/klipper: Rename `firmwareConfig` to `configFile`
Date: Mon, 21 Mar 2022 19:00:58 +0000
Message-ID: <165151.patch.9271773a7bfd@nixpkgs.nixlore.dev>
In-Reply-To: <165151@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151/commits/9271773a7bfd0871a1673c32fd372a0769cb4942
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 35ea125753bf..cd9cb7de8725 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -82,7 +82,7 @@ in
                 WARNING: Be careful with this option. Enabling this will automatically flash your microcontroller on e.g. nixos-rebuild.
                 This can potentially brick your microcontroller. Alternatively, use `klipper-flash-$mcu` to flash manually.
               '';
-              firmwareConfig = mkOption {
+              configFile = mkOption {
                 type = path;
                 description = "Path to firmware config which is generated using `klipper-genconf`";
               };
@@ -144,10 +144,10 @@ in
       with pkgs;
       let
         firmwares = mapAttrs
-          (mcu: { flashing, firmwareConfig }: pkgs.klipper-firmware.override {
+          (mcu: { flashing, configFile }: pkgs.klipper-firmware.override {
             flashDevice = if flashing.enable then cfg.settings."${mcu}".serial else null;
             mcu = lib.strings.sanitizeDerivationName mcu;
-            inherit firmwareConfig;
+            firmwareConfig = configFile;
           })
           cfg.firmwares;
         firmwareFlasher = mapAttrsToList
@@ -155,7 +155,7 @@ in
             mcu = lib.strings.sanitizeDerivationName mcu;
             klipper-firmware = firmware;
             flashDevice = cfg.settings."${mcu}".serial;
-            firmwareConfig = cfg.firmwares."${mcu}".firmwareConfig;
+            firmwareConfig = cfg.firmwares."${mcu}".configFile;
           })
           firmwares;
       in
