From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/pantheon: switch to xdg.mime.enable
Date: Tue, 31 May 2022 15:54:10 +0000
Message-ID: <175620.patch.9ca889d0fb95@nixpkgs.nixlore.dev>
In-Reply-To: <175620@nixpkgs.nixlore.dev>
References: <175620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175620/commits/9ca889d0fb951356f7ad6b41f95f978a8bff8268
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 083b12193dab..e3280dd4fb40 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -186,7 +186,6 @@ in
         hicolor-icon-theme
         onboard
         qgnomeplatform
-        shared-mime-info
         sound-theme-freedesktop
         xdg-user-dirs
       ] ++ (with pkgs.pantheon; [
@@ -224,6 +223,8 @@ in
       # Settings from elementary-default-settings
       environment.etc."gtk-3.0/settings.ini".source = "${pkgs.pantheon.elementary-default-settings}/etc/gtk-3.0/settings.ini";
 
+      xdg.mime.enable = true;
+
       xdg.portal.enable = true;
       xdg.portal.extraPortals = with pkgs.pantheon; [
         elementary-files
