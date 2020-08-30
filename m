From: "Emilio Perez" <emilio.perez-juarez@diamond.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/fontdir: use regexp to find font files
Date: Sun, 30 Aug 2020 21:04:58 +0000
Message-ID: <96697.patch.a5c0ba400487@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697/commits/a5c0ba40048734cd091d53454f30d853ed1fb3ca
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fontdir.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
index 45d821e7e883..098038fa6d21 100644
--- a/nixos/modules/config/fonts/fontdir.nix
+++ b/nixos/modules/config/fonts/fontdir.nix
@@ -5,13 +5,10 @@ with lib;
 let
 
   x11Fonts = pkgs.runCommand "X11-fonts" { preferLocalBuild = true; } ''
-    font_formats=('ttf' 'otf' 'pcf' 'pfa' 'pfb' 'bdf')
     mkdir -p "$out/share/X11-fonts"
-    for fmt in "''${font_formats[@]}"; do
-      find ${toString config.fonts.fonts} \
-        \( -name '*.'$fmt -o -name '*.'$fmt'.gz' \) \
-        -exec ln -sf -t "$out/share/X11-fonts" '{}' \;
-    done
+    font_regexp='.*\.\(ttf\|otf\|pcf\|pfa\|pfb\|bdf\)\(\.gz\)?'
+    find ${toString config.fonts.fonts} -regex "$font_regexp" \
+      -exec ln -sf -t "$out/share/X11-fonts" '{}' \;
     cd "$out/share/X11-fonts"
     ${pkgs.xorg.mkfontscale}/bin/mkfontscale
     ${pkgs.xorg.mkfontdir}/bin/mkfontdir
