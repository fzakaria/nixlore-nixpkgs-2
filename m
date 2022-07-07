From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/gnome: drop hicolor-icon-theme
Date: Thu, 07 Jul 2022 16:52:24 +0000
Message-ID: <180553.patch.5a2d44da57e0@nixpkgs.nixlore.dev>
In-Reply-To: <180553@nixpkgs.nixlore.dev>
References: <180553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180553/commits/5a2d44da57e0611fee0840706db96bbf78db0a22
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is already installed by xdg.icons.enable.

Let’s also enable that option explicitly to prevent users from accidentally
disabling it since GNOME will be severely broken without it.

(cherry picked from commit 016b99dce68d2957cecfbe8ee0a6b328f543cda8)
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index a3602ddac6c7..44ba47dff13b 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -367,8 +367,9 @@ in
       services.upower.enable = config.powerManagement.enable;
       services.xserver.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
 
-      # Explicitly enabled since GNOME will be severely broken without it.
+      # Explicitly enabled since GNOME will be severely broken without these.
       xdg.mime.enable = true;
+      xdg.icons.enable = true;
 
       xdg.portal.enable = true;
       xdg.portal.extraPortals = [
@@ -471,7 +472,6 @@ in
         pkgs.glib # for gsettings
         pkgs.gnome-menus
         pkgs.gtk3.out # for gtk-launch
-        pkgs.hicolor-icon-theme
         pkgs.xdg-user-dirs # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
       ];
     })
