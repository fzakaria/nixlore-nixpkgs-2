From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Throw users who have ignored stateVersion since 19.09 under the bus
Date: Thu, 22 Dec 2022 18:56:21 +0000
Message-ID: <207313.patch.4fce18a24b8d@nixpkgs.nixlore.dev>
In-Reply-To: <207313@nixpkgs.nixlore.dev>
References: <207313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207313/commits/4fce18a24b8dd11a80a91ec970352903e42f69d4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has the effect of allowing an empty configuration to be
valid without stateVersion.
---
 nixos/modules/services/x11/desktop-managers/xterm.nix | 5 +++--
 nixos/modules/system/boot/timesyncd.nix               | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/xterm.nix b/nixos/modules/services/x11/desktop-managers/xterm.nix
index 2b439effabe5..84ed4c19778e 100644
--- a/nixos/modules/services/x11/desktop-managers/xterm.nix
+++ b/nixos/modules/services/x11/desktop-managers/xterm.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, options, pkgs, ... }:
 
 with lib;
 
@@ -14,7 +14,8 @@ in
 
     services.xserver.desktopManager.xterm.enable = mkOption {
       type = types.bool;
-      default = versionOlder config.system.stateVersion "19.09" && xSessionEnabled;
+      default = options.system.stateVersion.highestPrio != (lib.mkOptionDefault { }).priority
+        && versionOlder config.system.stateVersion "19.09" && xSessionEnabled;
       defaultText = literalExpression ''versionOlder config.system.stateVersion "19.09" && config.services.xserver.enable;'';
       description = lib.mdDoc "Enable a xterm terminal as a desktop manager.";
     };
diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
index a6604802c38c..ed3a461295a9 100644
--- a/nixos/modules/system/boot/timesyncd.nix
+++ b/nixos/modules/system/boot/timesyncd.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ config, lib, options, ... }:
 
 with lib;
 
@@ -64,7 +64,7 @@ with lib;
       # workaround an issue of systemd-timesyncd not starting due to upstream systemd reverting their dynamic users changes
       #  - https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-492423742
       #  - https://github.com/systemd/systemd/issues/12131
-      mkIf (versionOlder config.system.stateVersion "19.09") ''
+      mkIf (options.system.stateVersion.highestPrio != (lib.mkOptionDefault { }).priority && versionOlder config.system.stateVersion "19.09") ''
         if [ -L /var/lib/systemd/timesync ]; then
           rm /var/lib/systemd/timesync
           mv /var/lib/private/systemd/timesync /var/lib/systemd/timesync
