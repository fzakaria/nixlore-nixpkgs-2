From: "sweenu" <brunoinec@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar(MediaPlayer): use python 3.10
Date: Thu, 27 Oct 2022 14:47:28 +0000
Message-ID: <198072.patch.6852d058af8e@nixpkgs.nixlore.dev>
In-Reply-To: <198072@nixpkgs.nixlore.dev>
References: <198072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198072/commits/6852d058af8e62ee36868e13a13219f7d8fc2c52
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waybar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index 115748635acf..f4b4d268abfd 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -29,7 +29,7 @@
 , traySupport     ? true,  libdbusmenu-gtk3
 , udevSupport     ? true,  udev
 , upowerSupport   ? true,  upower
-, withMediaPlayer ? false, glib, gobject-introspection, python3, python38Packages, playerctl
+, withMediaPlayer ? false, glib, gobject-introspection, python3, python310Packages, playerctl
 }:
 
 stdenv.mkDerivation rec {
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = lib.optionals withMediaPlayer [
     glib
     playerctl
-    python38Packages.pygobject3
+    python310Packages.pygobject3
   ];
   strictDeps = false;
 
