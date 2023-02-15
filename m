From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gnome2: apply dontDistribute on aliases
Date: Wed, 15 Feb 2023 15:21:54 +0000
Message-ID: <216488.patch.858c8341cbd6@nixpkgs.nixlore.dev>
In-Reply-To: <216488@nixpkgs.nixlore.dev>
References: <216488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216488/commits/858c8341cbd67fa4da35f1b638bc597359937413
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful to filter out aliases for defaultPkgConfigPackages and
mirrors what top-level aliases.nix is doing (partially at least).
---
 pkgs/desktops/gnome-2/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index b360924dc9ef..2bc30c5b58eb 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -1,5 +1,11 @@
 { config, stdenv, pkgs, lib }:
 
+let
+  mapAliases = lib.mapAttrs (_: alias:
+    if lib.isDerivation alias then lib.dontDistribute alias else alias
+  );
+in
+
 lib.makeScope pkgs.newScope (self: with self; {
 
 #### PLATFORM
@@ -41,7 +47,7 @@ lib.makeScope pkgs.newScope (self: with self; {
     autoreconfHook = pkgs.autoreconfHook269;
   };
 
-} // lib.optionalAttrs config.allowAliases {
+} // lib.optionalAttrs config.allowAliases (mapAliases {
   inherit (pkgs)
     # GTK Libs
     glib glibmm atk atkmm cairo pango pangomm gdk_pixbuf gtkmm2 libcanberra-gtk2
@@ -74,4 +80,4 @@ lib.makeScope pkgs.newScope (self: with self; {
   libgnomeprintui = throw "gnome2.libgnomeprintui has been removed"; # 2023-01-15
   libgtkhtml = throw "gnome2.libgtkhtml has been removed"; # 2023-01-15
   python_rsvg = throw "gnome2.python_rsvg has been removed"; # 2023-01-14
-})
+}))
