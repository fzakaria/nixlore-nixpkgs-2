From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sway: set default wallpaper
Date: Fri, 14 May 2021 13:47:14 +0000
Message-ID: <122992.patch.45978fac9947@nixpkgs.nixlore.dev>
In-Reply-To: <122992@nixpkgs.nixlore.dev>
References: <122992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122992/commits/45978fac994788c1e7fb8f7409f27a6102b9cf0f
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/sway.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index 2b69851b340b..95874d276e37 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -105,6 +105,22 @@ in {
       '';
     };
 
+    defaultWallpaper = mkOption {
+      type = with types; nullOr path;
+      default = pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom.gnomeFilePath;
+
+      defaultText = literalExample ''
+        pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom.gnomeFilePath;
+      '';
+
+      example = literalExample ''
+        null;
+      '';
+
+      description = ''
+        Default wallpaper. Set to `null` to not install a default wallpaper.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -126,6 +142,12 @@ in {
           # user environments (e.g. required for screen sharing and Pinentry prompts):
           exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK
         '';
+      } // lib.optionalAttrs (cfg.defaultWallpaper != null) {
+        "sway/config.d/wallpaper.conf".source = pkgs.writeText "wallpaper.conf" ''
+          # Set the default wallpaper
+          output '*' background "/etc/sway/wallpaper" fill
+        '';
+        "sway/wallpaper".source = cfg.defaultWallpaper;
       };
     };
     security.pam.services.swaylock = {};
