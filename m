From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] clutter-gst: enable strictDeps
Date: Sat, 25 Mar 2023 22:12:11 +0000
Message-ID: <223142.patch.4e223a3b6809@nixpkgs.nixlore.dev>
In-Reply-To: <223142@nixpkgs.nixlore.dev>
References: <223142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223142/commits/4e223a3b68092f2917578e3aba703aee1cecac04
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix cross

cogl propagates gobject-introspection to buildInputs so thats why it has been working
so far

checked with diffing
---
 pkgs/development/libraries/clutter-gst/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/clutter-gst/default.nix b/pkgs/development/libraries/clutter-gst/default.nix
index e00cda47da6d..4d21cd10f8ef 100644
--- a/pkgs/development/libraries/clutter-gst/default.nix
+++ b/pkgs/development/libraries/clutter-gst/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, fetchpatch, lib, stdenv, pkg-config, clutter, gtk3, glib, cogl, gnome, gdk-pixbuf }:
+{ fetchurl, fetchpatch, lib, stdenv, pkg-config, clutter, gtk3, glib, cogl, gnome, gdk-pixbuf, gobject-introspection }:
 
 stdenv.mkDerivation rec {
   pname = "clutter-gst";
@@ -21,8 +21,9 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config glib gobject-introspection ];
   propagatedBuildInputs = [ clutter gtk3 glib cogl gdk-pixbuf ];
-  nativeBuildInputs = [ pkg-config ];
 
   postBuild = "rm -rf $out/share/gtk-doc";
 
