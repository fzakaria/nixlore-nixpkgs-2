From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pantheon: drop pantheon-agent-geoclue2
Date: Wed, 24 May 2023 09:29:50 +0000
Message-ID: <233779.patch.bc87bd10bd64@nixpkgs.nixlore.dev>
In-Reply-To: <233779@nixpkgs.nixlore.dev>
References: <233779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233779/commits/bc87bd10bd6426ffc91dacc5f7704b40ac288f04
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that a `true` is added to sessionCommands since sessionPath
is now empty and if nothing is there bash will report syntax errors.
---
 .../services/x11/desktop-managers/pantheon.nix    | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index c61c53642f4b..c46041a25d31 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -92,10 +92,6 @@ in
 
   config = mkMerge [
     (mkIf cfg.enable {
-      services.xserver.desktopManager.pantheon.sessionPath = utils.removePackagesByName [
-        pkgs.pantheon.pantheon-agent-geoclue2
-      ] config.environment.pantheon.excludePackages;
-
       services.xserver.displayManager.sessionPackages = [ pkgs.pantheon.elementary-session-settings ];
 
       # Ensure lightdm is used when Pantheon is enabled
@@ -113,6 +109,7 @@ in
 
       services.xserver.displayManager.sessionCommands = ''
         if test "$XDG_CURRENT_DESKTOP" = "Pantheon"; then
+            true
             ${concatMapStrings (p: ''
               if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
                 export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
@@ -161,12 +158,9 @@ in
       services.xserver.updateDbusEnvironment = true;
       services.zeitgeist.enable = mkDefault true;
       services.geoclue2.enable = mkDefault true;
-      # pantheon has pantheon-agent-geoclue2
-      services.geoclue2.enableDemoAgent = false;
-      services.geoclue2.appConfig."io.elementary.desktop.agent-geoclue2" = {
-        isAllowed = true;
-        isSystem = true;
-      };
+      # TODO: investigate why "demo" is needed here
+      # https://github.com/elementary/seeds/pull/100#issuecomment-1562310351
+      services.geoclue2.enableDemoAgent = true;
       services.udev.packages = [
         pkgs.pantheon.gnome-settings-daemon
         # Force enable KMS modifiers for devices that require them.
@@ -216,7 +210,6 @@ in
         # Services
         elementary-capnet-assist
         elementary-notifications
-        pantheon-agent-geoclue2
         pantheon-agent-polkit
       ])) config.environment.pantheon.excludePackages;
 
