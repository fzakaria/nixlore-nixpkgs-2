From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] libgnomekbd: fix cross and build introspection data
Date: Thu, 15 Sep 2022 14:57:39 +0000
Message-ID: <191342.patch.a52d95ac10bd@nixpkgs.nixlore.dev>
In-Reply-To: <191342@nixpkgs.nixlore.dev>
References: <191342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191342/commits/a52d95ac10bda7b81383bac1c1f69d8ab1d6f842
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they weren't being built before at all
---
 pkgs/development/libraries/libgnomekbd/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgnomekbd/default.nix b/pkgs/development/libraries/libgnomekbd/default.nix
index 957c21342524..5efd751bbb1e 100644
--- a/pkgs/development/libraries/libgnomekbd/default.nix
+++ b/pkgs/development/libraries/libgnomekbd/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, file, intltool, glib, gtk3, libxklavier, wrapGAppsHook, gnome }:
+{ lib, stdenv, fetchurl, pkg-config, file, intltool, glib, gtk3, libxklavier, wrapGAppsHook, gnome, gobject-introspection }:
 
 stdenv.mkDerivation rec {
   pname = "libgnomekbd";
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     intltool
     pkg-config
     wrapGAppsHook
+    glib
+    gobject-introspection
   ];
 
   # Requires in libgnomekbd.pc
@@ -25,6 +27,11 @@ stdenv.mkDerivation rec {
     glib
   ];
 
+  postPatch = ''
+    substituteInPlace libgnomekbd/Makefile.in \
+      --replace "shell pkg-config" 'shell $(PKG_CONFIG)'
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
