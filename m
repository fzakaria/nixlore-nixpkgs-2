From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] xdg-desktop-portal-gtk: add gnome-settings-daemon
Date: Fri, 21 Aug 2020 18:04:38 +0000
Message-ID: <95916.patch.aaa66d8d887c@nixpkgs.nixlore.dev>
In-Reply-To: <95916@nixpkgs.nixlore.dev>
References: <95916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95916/commits/aaa66d8d887c73f643246ac1a684fcb1521543b8
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes "xdg-desktop-portal-gtk breaks font hinting".
Aka, nixos/nixpkgs#93199.

(cherry picked from commit 749418c6b4c0c270b37f3e9616976ec7bbb52c4d)
---
 pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
index 3dd6fd245195..041f76c7b1be 100644
--- a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
     gtk3
     gnome3.gnome-desktop
+    gnome3.gnome-settings-daemon # schemas needed for settings api (fonts, etc)
   ];
 
   meta = with stdenv.lib; {
