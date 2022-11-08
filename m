From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/cinnamon: switch to xdg.icons.enable
Date: Tue, 08 Nov 2022 08:34:44 +0000
Message-ID: <200167.patch.e88b1dc9c888@nixpkgs.nixlore.dev>
In-Reply-To: <200167@nixpkgs.nixlore.dev>
References: <200167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200167/commits/e88b1dc9c8885b2853499f013101bfc68c80b1fe
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We enable this option explicitly to prevent users from accidentally
disabling it and getting a broken desktop.
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index f5a03aee614f..9b29a5ddc6a2 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -156,7 +156,6 @@ in
 
         # theme
         gnome.adwaita-icon-theme
-        hicolor-icon-theme
         gnome.gnome-themes-extra
         gtk3.out
         mint-artwork
@@ -171,6 +170,7 @@ in
       ];
 
       xdg.mime.enable = true;
+      xdg.icons.enable = true;
 
       # Override GSettings schemas
       environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
