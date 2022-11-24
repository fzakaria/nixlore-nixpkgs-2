From: "kunny" <97749920+bigshaq9999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix icon them name
Date: Thu, 24 Nov 2022 17:04:37 +0000
Message-ID: <202706.patch.970fb94c457c@nixpkgs.nixlore.dev>
In-Reply-To: <202706@nixpkgs.nixlore.dev>
References: <202706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202706/commits/970fb94c457c568a3d6296b1f4dc92f70e431703
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icon theme name is no longer 'oomox-gruvbox-dark' but 'Gruvbox-Dark'
https://github.com/jmattheis/gruvbox-dark-icons-gtk/blob/master/index.theme
---
 pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
index 7b779191b6b2..62189c81ab93 100644
--- a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
+++ b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
@@ -16,10 +16,10 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ breeze-icons gnome-icon-theme hicolor-icon-theme ];
 
   installPhase = ''
-    mkdir -p $out/share/icons/oomox-gruvbox-dark
+    mkdir -p $out/share/icons/Gruvbox-Dark
     rm README.md
-    cp -r * $out/share/icons/oomox-gruvbox-dark
-    gtk-update-icon-cache $out/share/icons/oomox-gruvbox-dark
+    cp -r * $out/share/icons/Gruvbox-Dark
+    gtk-update-icon-cache $out/share/icons/Gruvbox-Dark
   '';
 
   dontDropIconThemeCache = true;
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
-    maintainers = [ maintainers.nomisiv ];
+    maintainers = with maintainers; [ nomisiv bigshaq9999 ];
   };
 }
