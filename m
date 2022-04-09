From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orchis-theme: rename wallpapers
Date: Sat, 09 Apr 2022 10:36:06 +0000
Message-ID: <167979.patch.858ff80a21a3@nixpkgs.nixlore.dev>
In-Reply-To: <167979@nixpkgs.nixlore.dev>
References: <167979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167979/commits/858ff80a21a365f71e8c54d5468369532321fd40
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/orchis-theme/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
index ccaee7f65522..2b8e0a3df4e6 100644
--- a/pkgs/data/themes/orchis-theme/default.nix
+++ b/pkgs/data/themes/orchis-theme/default.nix
@@ -45,7 +45,9 @@ rec {
     bash install.sh -d $out/share/themes -t all ${lib.optionalString (tweaks != []) "--tweaks " + builtins.toString tweaks}
     ${lib.optionalString withWallpapers ''
       mkdir -p $out/share/backgrounds
-      cp src/wallpaper/{1080p,2k,4k}.jpg $out/share/backgrounds
+      for f in {1080p,2k,4k}.jpg; do
+        cp src/wallpaper/$f $out/share/backgrounds/Orchis-$f
+      done
     ''}
     runHook postInstall
   '';
