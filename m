From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma: remove systemdBoot option
Date: Sun, 24 Jul 2022 08:00:21 +0000
Message-ID: <182667.patch.79febf1700bc@nixpkgs.nixlore.dev>
In-Reply-To: <182667@nixpkgs.nixlore.dev>
References: <182667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182667/commits/79febf1700bce77c607fec2027ba23978b7cfd11
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's enabled by default in 5.25 and up, and the old startup method
isn't really supported anymore. If anyone wants to shoot themselves
in the foot, they can edit startkderc manually.
---
 .../services/x11/desktop-managers/plasma5.nix | 30 +------------------
 1 file changed, 1 insertion(+), 29 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 0d17d136798c..4138e952433a 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -186,12 +186,6 @@ in
       description = "Enable HiDPI scaling in Qt.";
     };
 
-    runUsingSystemd = mkOption {
-      description = "Use systemd to manage the Plasma session";
-      type = types.bool;
-      default = false;
-    };
-
     excludePackages = mkOption {
       description = "List of default packages to exclude from the configuration";
       type = types.listOf types.package;
@@ -232,6 +226,7 @@ in
   };
 
   imports = [
+    (mkRemovedOptionModule [ "services" "xserver" "desktopManager" "plasma5" "runUsingSystemd" ] "systemd startup is now enabled by default.")
     (mkRemovedOptionModule [ "services" "xserver" "desktopManager" "plasma5" "enableQt4Support" ] "Phonon no longer supports Qt 4.")
     (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "kde5" ] [ "services" "xserver" "desktopManager" "plasma5" ])
   ];
@@ -426,15 +421,6 @@ in
       security.pam.services.lightdm.enableKwallet = true;
       security.pam.services.sddm.enableKwallet = true;
 
-      systemd.user.services = {
-        plasma-early-setup = mkIf cfg.runUsingSystemd {
-          description = "Early Plasma setup";
-          wantedBy = [ "graphical-session-pre.target" ];
-          serviceConfig.Type = "oneshot";
-          script = activationScript;
-        };
-      };
-
       xdg.portal.enable = true;
       xdg.portal.extraPortals = [ plasma5.xdg-desktop-portal-kde ];
 
@@ -494,20 +480,6 @@ in
             print-manager
           ];
       in requiredPackages ++ utils.removePackagesByName optionalPackages cfg.excludePackages;
-
-      systemd.user.services = {
-        plasma-run-with-systemd = {
-          description = "Run KDE Plasma via systemd";
-          wantedBy = [ "basic.target" ];
-          serviceConfig.Type = "oneshot";
-          script = ''
-            ${set_XDG_CONFIG_HOME}
-
-            ${kdeFrameworks.kconfig}/bin/kwriteconfig5 \
-              --file startkderc --group General --key systemdBoot ${lib.boolToString cfg.runUsingSystemd}
-          '';
-        };
-      };
     })
 
     # Plasma Mobile
