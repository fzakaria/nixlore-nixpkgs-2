From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/kanata: remove a limit that number of devices cannot be 0
Date: Tue, 14 Feb 2023 16:13:38 +0000
Message-ID: <216331.patch.111c48e91e07@nixpkgs.nixlore.dev>
In-Reply-To: <216331@nixpkgs.nixlore.dev>
References: <216331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216331/commits/111c48e91e07b85a671d13c52725d7acd6df5708
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.0.8, kanata can automatically detect keyboard devices if
linux-dev is not in config.
---
 nixos/modules/services/hardware/kanata.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
index 958eb8e402e1..e1f00b7b2eb1 100644
--- a/nixos/modules/services/hardware/kanata.nix
+++ b/nixos/modules/services/hardware/kanata.nix
@@ -8,8 +8,7 @@ let
   keyboard = {
     options = {
       devices = mkOption {
-        type = types.addCheck (types.listOf types.str)
-          (devices: (length devices) > 0);
+        type = types.listOf types.str;
         example = [ "/dev/input/by-id/usb-0000_0000-event-kbd" ];
         description = mdDoc "Paths to keyboard devices.";
       };
@@ -71,12 +70,13 @@ let
 
   mkName = name: "kanata-${name}";
 
-  mkDevices = devices: concatStringsSep ":" devices;
+  mkDevices = devices:
+    optionalString ((length devices) > 0) "linux-dev ${concatStringsSep ":" devices}";
 
   mkConfig = name: keyboard: pkgs.writeText "${mkName name}-config.kdb" ''
     (defcfg
       ${keyboard.extraDefCfg}
-      linux-dev ${mkDevices keyboard.devices}
+      ${mkDevices keyboard.devices}
       linux-continue-if-no-devs-found yes)
 
     ${keyboard.config}
