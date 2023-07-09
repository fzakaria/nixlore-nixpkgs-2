From: "aedsm" <132681735+aedsm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desktop-managers: add file option for a wallpaper
Date: Sun, 09 Jul 2023 12:50:41 +0000
Message-ID: <242472.patch.14754a5f5ca2@nixpkgs.nixlore.dev>
In-Reply-To: <242472@nixpkgs.nixlore.dev>
References: <242472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242472/commits/14754a5f5ca275094caed5d68d6c5437f9aa0405
X-GitHub-Login: aedsm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add an option [file] to configure a file path for a wallpaper
---
 .../services/x11/desktop-managers/default.nix       | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 66cb4ee29c0a..5706202eecb1 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -54,6 +54,15 @@ in
             When set to `false` the wallpaper is duplicated to all screens.
           '';
         };
+
+        file = mkOption {
+          type = types.str;
+          default = ''$HOME/.background-image'';
+          example = "/nix/store/k25jwgh7hjm2nbp77xq0vcl5dx3j7l9h-Tux.png";
+          description = lib.mdDoc ''
+            Set a file path to a wallpaper (e.g. in the nix store). As string value.
+          '';
+        };
       };
 
       session = mkOption {
@@ -75,8 +84,8 @@ in
           # literal newline to ensure d.start's last line is not appended to
           + optionalString (needBGCond d) ''
 
-            if [ -e $HOME/.background-image ]; then
-              ${pkgs.feh}/bin/feh --bg-${cfg.wallpaper.mode} ${optionalString cfg.wallpaper.combineScreens "--no-xinerama"} $HOME/.background-image
+            if [ -e ${cfg.wallpaper.file} ]; then
+              ${pkgs.feh}/bin/feh --bg-${cfg.wallpaper.mode} ${optionalString cfg.wallpaper.combineScreens "--no-xinerama"} ${cfg.wallpaper.file}
             fi
           '';
         });
