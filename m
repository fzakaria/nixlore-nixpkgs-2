From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sway: Update the extraPackages examples
Date: Thu, 06 May 2021 14:13:24 +0000
Message-ID: <121925.patch.dd9774638836@nixpkgs.nixlore.dev>
In-Reply-To: <121925@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925/commits/dd9774638836b4849064cd3b4827bd776e097086
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/sway.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index ce34e81267e6..e999c66ecd27 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -97,8 +97,24 @@ in {
       '';
       example = literalExample ''
         with pkgs; [
-          i3status i3status-rust
-          termite rofi light
+          # To run Qt5 applications natively on Wayland:
+          qt5.qtwayland
+          # Status bars:
+          i3status waybar
+          # Notification daemon:
+          mako
+          # Screenshots
+          grim slurp sway-contrib.grimshot
+          # dmenu replacements:
+          bemenu
+          # Redshift
+          gammastep wlsunset
+          # Alternative terminals:
+          foot
+          # Backlight management:
+          brightnessctl
+          # Clipboard:
+          wl-clipboard
         ]
       '';
       description = ''
