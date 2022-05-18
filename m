From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/pantheon: use pantheon.gnome-settings-daemon
Date: Wed, 18 May 2022 05:48:15 +0000
Message-ID: <173459.patch.6f23ca82bd16@nixpkgs.nixlore.dev>
In-Reply-To: <173459@nixpkgs.nixlore.dev>
References: <173459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173459/commits/6f23ca82bd169d6f169d64e359bb80311a410068
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pantheon.gnome-settings-daemon *is* gnome.gnome-settings-daemon338,
doing this so I don't need to update this on every GSD update.
---
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 004d14b634d4..7db031b04c40 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -167,10 +167,10 @@ in
         isSystem = true;
       };
       services.udev.packages = [
-        pkgs.gnome.gnome-settings-daemon338
+        pkgs.pantheon.gnome-settings-daemon
       ];
       systemd.packages = [
-        pkgs.gnome.gnome-settings-daemon338
+        pkgs.pantheon.gnome-settings-daemon
       ];
       programs.dconf.enable = true;
       networking.networkmanager.enable = mkDefault true;
@@ -216,7 +216,7 @@ in
         pantheon-agent-polkit
       ]) ++ (utils.removePackagesByName [
         gnome.gnome-font-viewer
-        gnome.gnome-settings-daemon338
+        pantheon.gnome-settings-daemon
       ] config.environment.pantheon.excludePackages);
 
       programs.evince.enable = mkDefault true;
