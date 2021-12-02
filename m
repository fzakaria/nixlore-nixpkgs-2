From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pop-icon-theme: remove some dependencies
Date: Thu, 02 Dec 2021 19:20:45 +0000
Message-ID: <148320.patch.b9d4794ff986@nixpkgs.nixlore.dev>
In-Reply-To: <148320@nixpkgs.nixlore.dev>
References: <148320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148320/commits/b9d4794ff9867892a546c7caec91973a891a3cdf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Some third-party inherits have been removed from the icon theme by
upstream. See https://github.com/pop-os/icon-theme/pull/100

(cherry picked from commit 2ae84eb551220de68abf5ac55a0d95c1cefc69da)
---
 pkgs/data/icons/pop-icon-theme/default.nix | 8 ++------
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/icons/pop-icon-theme/default.nix b/pkgs/data/icons/pop-icon-theme/default.nix
index 3f980539a110..bb94a36d98d7 100644
--- a/pkgs/data/icons/pop-icon-theme/default.nix
+++ b/pkgs/data/icons/pop-icon-theme/default.nix
@@ -4,9 +4,7 @@
 , meson
 , ninja
 , gtk3
-, breeze-icons
-, gnome
-, pantheon
+, adwaita-icon-theme
 , hicolor-icon-theme
 }:
 
@@ -28,9 +26,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    breeze-icons
-    gnome.adwaita-icon-theme
-    pantheon.elementary-icon-theme
+    adwaita-icon-theme
     hicolor-icon-theme
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b62a8402c31b..2aacf653142f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23533,7 +23533,7 @@ with pkgs;
   pop-gtk-theme = callPackage ../data/themes/pop-gtk { };
 
   pop-icon-theme = callPackage ../data/icons/pop-icon-theme {
-    inherit (plasma5Packages) breeze-icons;
+    inherit (gnome) adwaita-icon-theme;
   };
 
   powerline-fonts = callPackage ../data/fonts/powerline-fonts { };
