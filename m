From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/gnome: Move sessionPath to core-shell group
Date: Thu, 07 Jul 2022 16:52:25 +0000
Message-ID: <180553.patch.b63469629c61@nixpkgs.nixlore.dev>
In-Reply-To: <180553@nixpkgs.nixlore.dev>
References: <180553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180553/commits/b63469629c61ef4d1c0416d2eccdd37609fc6e70
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow people to disable these packages.

(cherry picked from commit ca23e4210555f1bcb1a6b628bbe1d5e40f1b9d8d)
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 44ba47dff13b..766e1d5ab202 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -189,7 +189,6 @@ in
 
           Note that this should be a last resort; patching the package is preferred (see GPaste).
         '';
-        apply = list: list ++ [ pkgs.gnome.gnome-shell pkgs.gnome.gnome-shell-extensions ];
       };
 
       favoriteAppsOverride = mkOption {
@@ -404,6 +403,11 @@ in
     })
 
     (mkIf serviceCfg.core-shell.enable {
+      services.xserver.desktopManager.gnome.sessionPath = [
+        pkgs.gnome.gnome-shell
+        pkgs.gnome.gnome-shell-extensions
+      ];
+
       services.colord.enable = mkDefault true;
       services.gnome.chrome-gnome-shell.enable = mkDefault true;
       services.gnome.glib-networking.enable = true;
