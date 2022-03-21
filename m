From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/klipper: Remove automatic flashing option `flashing.enable`
Date: Mon, 21 Mar 2022 19:01:00 +0000
Message-ID: <165151.patch.b391d98a7103@nixpkgs.nixlore.dev>
In-Reply-To: <165151@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151/commits/b391d98a710378a6f930877adb5fa6433ae71928
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix   | 19 ++++++++-----------
 pkgs/servers/klipper/klipper-firmware.nix |  3 +--
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index cd9cb7de8725..fee7779141cd 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -76,11 +76,9 @@ in
         type = with types; attrsOf
           (submodule {
             options = {
-              flashing.enable = mkEnableOption ''
-                automatic flashing of firmware to microcontroller
-
-                WARNING: Be careful with this option. Enabling this will automatically flash your microcontroller on e.g. nixos-rebuild.
-                This can potentially brick your microcontroller. Alternatively, use `klipper-flash-$mcu` to flash manually.
+              enable = mkEnableOption ''
+                building of firmware and addition of klipper-flash tools for manual flashing.
+                This will add `klipper-flash-$mcu` scripts to your environment which can be called to flash the firmware.
               '';
               configFile = mkOption {
                 type = path;
@@ -143,15 +141,14 @@ in
     environment.systemPackages =
       with pkgs;
       let
-        firmwares = mapAttrs
-          (mcu: { flashing, configFile }: pkgs.klipper-firmware.override {
-            flashDevice = if flashing.enable then cfg.settings."${mcu}".serial else null;
+        firmwares = filterAttrs (n: v: v!= null) (mapAttrs
+          (mcu: { enable, configFile }: if enable then pkgs.klipper-firmware.override {
             mcu = lib.strings.sanitizeDerivationName mcu;
             firmwareConfig = configFile;
-          })
-          cfg.firmwares;
+          } else null)
+          cfg.firmwares);
         firmwareFlasher = mapAttrsToList
-          (mcu: firmware: pkgs.callPackage pkgs.klipper-flash.override {
+          (mcu: firmware: pkgs.klipper-flash.override {
             mcu = lib.strings.sanitizeDerivationName mcu;
             klipper-firmware = firmware;
             flashDevice = cfg.settings."${mcu}".serial;
diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index ccff83d9d58a..f80cec0b687e 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -14,7 +14,6 @@
 , stm32flash
 , mcu ? "mcu"
 , firmwareConfig ? ./simulator.cfg
-, flashDevice ? null
 }: stdenv.mkDerivation rec {
   name = "klipper-firmware-${mcu}-${version}";
   version = klipper.version;
@@ -49,7 +48,7 @@
     mkdir -p $out
     cp ./.config $out/config
     cp -r out/* $out
-  '' + lib.optionalString (flashDevice != null) "make FLASH_DEVICE=${toString flashDevice} OUT=$out/ KCONFIG_CONFIG=$out/config flash";
+  '';
 
   dontFixup = true;
 
