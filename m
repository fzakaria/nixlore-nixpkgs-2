From: "Felix Uhl" <felix.uhl@netlight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-bar: Fix display of svg icons
Date: Fri, 25 Aug 2023 09:14:38 +0000
Message-ID: <251337.patch.7547f3c0ab0b@nixpkgs.nixlore.dev>
In-Reply-To: <251337@nixpkgs.nixlore.dev>
References: <251337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251337/commits/7547f3c0ab0b072b2ab6e3e30d1ae837883c0a18
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nwg-bar ships with default icons in SVG format, but they can't be
displayed, see https://github.com/nwg-piotr/nwg-bar/issues/23.

Using wrapGAppsHook and adding librsvg to the dependencies should
fix this, see
https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gdk-pixbuf
---
 pkgs/applications/misc/nwg-bar/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/nwg-bar/default.nix b/pkgs/applications/misc/nwg-bar/default.nix
index 4dec8077d94a5..0c30fac6a5ba0 100644
--- a/pkgs/applications/misc/nwg-bar/default.nix
+++ b/pkgs/applications/misc/nwg-bar/default.nix
@@ -1,4 +1,11 @@
-{ lib, buildGoModule, fetchFromGitHub, pkg-config, gtk3, gtk-layer-shell }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, librsvg
+, pkg-config
+, gtk3
+, gtk-layer-shell
+, wrapGAppsHook }:
 
 buildGoModule rec {
   pname = "nwg-bar";
@@ -19,9 +26,9 @@ buildGoModule rec {
 
   vendorHash = "sha256-mqcXhnja8ed7vXIqOKBsNrcbrcaycTQXG1jqdc6zcyI=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
 
-  buildInputs = [ gtk3 gtk-layer-shell ];
+  buildInputs = [ gtk3 gtk-layer-shell librsvg ];
 
   preInstall = ''
     mkdir -p $out/share/nwg-bar
