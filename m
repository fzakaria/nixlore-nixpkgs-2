From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/gnome: drop shared-mime-info
Date: Thu, 07 Jul 2022 16:52:22 +0000
Message-ID: <180553.patch.c70632ce2e6f@nixpkgs.nixlore.dev>
In-Reply-To: <180553@nixpkgs.nixlore.dev>
References: <180553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180553/commits/c70632ce2e6f5f38232bf302a0b9334a17353ee4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is already installed by xdg.mime.enable.

Let’s also enable that option explicitly to prevent users from accidentally
disabling it since GNOME will be severely broken without it.

(cherry picked from commit aad39fe41a3c9d7fb0dd438748c02f29e08fa15b)
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index e7e626c66f02..a3602ddac6c7 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -367,6 +367,9 @@ in
       services.upower.enable = config.powerManagement.enable;
       services.xserver.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
 
+      # Explicitly enabled since GNOME will be severely broken without it.
+      xdg.mime.enable = true;
+
       xdg.portal.enable = true;
       xdg.portal.extraPortals = [
         pkgs.xdg-desktop-portal-gnome
@@ -469,7 +472,6 @@ in
         pkgs.gnome-menus
         pkgs.gtk3.out # for gtk-launch
         pkgs.hicolor-icon-theme
-        pkgs.shared-mime-info # for update-mime-database
         pkgs.xdg-user-dirs # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
       ];
     })
