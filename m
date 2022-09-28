From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orchis-theme: add argument to change border-radius
Date: Wed, 28 Sep 2022 11:51:04 +0000
Message-ID: <193319.patch.0e1010529777@nixpkgs.nixlore.dev>
In-Reply-To: <193319@nixpkgs.nixlore.dev>
References: <193319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193319/commits/0e1010529777145e505faeb3a1efc4eded2c5a58
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the new release changing the border radius of buttons is
possible by setting the flag `--round`.
---
 pkgs/data/themes/orchis-theme/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
index 2f59bbc58bdb..7a98cd626e60 100644
--- a/pkgs/data/themes/orchis-theme/default.nix
+++ b/pkgs/data/themes/orchis-theme/default.nix
@@ -5,6 +5,7 @@
 , gnome-themes-extra
 , gtk-engine-murrine
 , sassc
+, border-radius ? null # Suggested: 2 < value < 16
 , tweaks ? [ ] # can be "solid" "compact" "black" "primary"
 , withWallpapers ? false
 }:
@@ -42,7 +43,9 @@ rec {
 
   installPhase = ''
     runHook preInstall
-    bash install.sh -d $out/share/themes -t all ${lib.optionalString (tweaks != []) "--tweaks " + builtins.toString tweaks}
+    bash install.sh -d $out/share/themes -t all \
+      ${lib.optionalString (tweaks != []) "--tweaks " + builtins.toString tweaks} \
+      ${lib.optionalString (!isNull border-radius) ("--round " + builtins.toString border-radius + "px")}
     ${lib.optionalString withWallpapers ''
       mkdir -p $out/share/backgrounds
       cp src/wallpaper/{1080p,2k,4k}.jpg $out/share/backgrounds
