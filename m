From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/klipper: Rename `flashingEnable` to `flashing.enable`
Date: Mon, 21 Mar 2022 19:00:57 +0000
Message-ID: <165151.patch.7200dc665118@nixpkgs.nixlore.dev>
In-Reply-To: <165151@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151/commits/7200dc665118e227855a6fc03cc8a93a0628f3bd
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 457a0ccfdde8..35ea125753bf 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -76,7 +76,7 @@ in
         type = with types; attrsOf
           (submodule {
             options = {
-              enableFlashing = mkEnableOption ''
+              flashing.enable = mkEnableOption ''
                 automatic flashing of firmware to microcontroller
 
                 WARNING: Be careful with this option. Enabling this will automatically flash your microcontroller on e.g. nixos-rebuild.
@@ -144,8 +144,8 @@ in
       with pkgs;
       let
         firmwares = mapAttrs
-          (mcu: { enableFlashing, firmwareConfig }: pkgs.klipper-firmware.override {
-            flashDevice = if enableFlashing then cfg.settings."${mcu}".serial else null;
+          (mcu: { flashing, firmwareConfig }: pkgs.klipper-firmware.override {
+            flashDevice = if flashing.enable then cfg.settings."${mcu}".serial else null;
             mcu = lib.strings.sanitizeDerivationName mcu;
             inherit firmwareConfig;
           })
