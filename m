From: "cirkku" <81242398+cirkku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove wasted space from default.nix
Date: Sat, 14 May 2022 22:48:24 +0000
Message-ID: <173069.patch.f5d3de75110c@nixpkgs.nixlore.dev>
In-Reply-To: <173069@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069/commits/f5d3de75110c02052e679c70dca9651694ad185d
X-GitHub-Login: cirkku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/colloid/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/data/themes/colloid/default.nix b/pkgs/data/themes/colloid/default.nix
index aaec03a7f85b..a8d8d131f5f5 100644
--- a/pkgs/data/themes/colloid/default.nix
+++ b/pkgs/data/themes/colloid/default.nix
@@ -39,10 +39,8 @@ in
 
   installPhase = ''
     runHook preInstall
-    
     HOME=./tmp
     bash install.sh -d $out/share/themes -t all ${lib.optionalString (tweaks != []) "--tweaks " + builtins.toString tweaks}
-
     runHook postInstall
   '';
 
@@ -51,7 +49,6 @@ in
     rm -rf ./tmp
   '';
 
-
   meta = with lib; {
     description = "Gtk MacOS and Nord inspired gtk theme";
     homepage = "https://github.com/vinceliuice/Colloid-gtk-theme";
