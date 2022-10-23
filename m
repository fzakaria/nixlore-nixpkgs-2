From: "7FM" <41307817+7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: fix withMediaPlayer propagatedBuildInputs
Date: Sun, 23 Oct 2022 22:21:16 +0000
Message-ID: <197442.patch.e4d63ba6ef20@nixpkgs.nixlore.dev>
In-Reply-To: <197442@nixpkgs.nixlore.dev>
References: <197442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197442/commits/e4d63ba6ef20a58c1c66b8d276f534cf92ed5231
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `python38Packages.pygobject3` doesn't compile anymore. Hence, use `python3.pkgs.pygobject3` to utilize the latest version of `pygobject3`.
---
 pkgs/applications/misc/waybar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index 115748635acf..80a2047b61f8 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -29,7 +29,7 @@
 , traySupport     ? true,  libdbusmenu-gtk3
 , udevSupport     ? true,  udev
 , upowerSupport   ? true,  upower
-, withMediaPlayer ? false, glib, gobject-introspection, python3, python38Packages, playerctl
+, withMediaPlayer ? false, glib, gobject-introspection, python3, playerctl
 }:
 
 stdenv.mkDerivation rec {
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = lib.optionals withMediaPlayer [
     glib
     playerctl
-    python38Packages.pygobject3
+    python3.pkgs.pygobject3
   ];
   strictDeps = false;
 
