From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/klipper: Rename `firmware` option to `firmwares`
Date: Mon, 21 Mar 2022 19:00:56 +0000
Message-ID: <165151.patch.bc96bf2e0681@nixpkgs.nixlore.dev>
In-Reply-To: <165151@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151/commits/bc96bf2e0681be3f8f4805ce8f682a1b6cbd5163
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index e5a88155b67f..457a0ccfdde8 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -46,6 +46,7 @@ in
         default = null;
         description = ''
           User account under which Klipper runs.
+
           If null is specified (default), a temporary user will be created by systemd.
         '';
       };
@@ -55,6 +56,7 @@ in
         default = null;
         description = ''
           Group account under which Klipper runs.
+
           If null is specified (default), a temporary user will be created by systemd.
         '';
       };
@@ -68,7 +70,7 @@ in
         '';
       };
 
-      firmware = mkOption {
+      firmwares = mkOption {
         description = "Firmwares klipper should manage";
         default = { };
         type = with types; attrsOf
@@ -102,7 +104,7 @@ in
         message = "Option klipper.group is not set when a user is specified.";
       }
       {
-        assertion = foldl (a: b: a && b) true (mapAttrsToList (mcu: _: mcu != null -> (hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)) cfg.firmware);
+        assertion = foldl (a: b: a && b) true (mapAttrsToList (mcu: _: mcu != null -> (hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)) cfg.firmwares);
         message = "Option klipper.settings.$mcu.serial must be set when klipper.firmware.$mcu is specified";
       }
     ];
@@ -147,13 +149,13 @@ in
             mcu = lib.strings.sanitizeDerivationName mcu;
             inherit firmwareConfig;
           })
-          cfg.firmware;
+          cfg.firmwares;
         firmwareFlasher = mapAttrsToList
           (mcu: firmware: pkgs.callPackage pkgs.klipper-flash.override {
             mcu = lib.strings.sanitizeDerivationName mcu;
             klipper-firmware = firmware;
             flashDevice = cfg.settings."${mcu}".serial;
-            firmwareConfig = cfg.firmware."${mcu}".firmwareConfig;
+            firmwareConfig = cfg.firmwares."${mcu}".firmwareConfig;
           })
           firmwares;
       in
