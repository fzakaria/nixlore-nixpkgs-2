From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apostrophe: use fonts from fira-mono
Date: Thu, 23 Mar 2023 12:18:50 +0000
Message-ID: <222714.patch.84b94b7d804d@nixpkgs.nixlore.dev>
In-Reply-To: <222714@nixpkgs.nixlore.dev>
References: <222714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222714/commits/84b94b7d804d63c888b03a64545bcd04148d348b
X-GitHub-Login: hellerbarde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/apostrophe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/apostrophe/default.nix b/pkgs/applications/editors/apostrophe/default.nix
index 674b27330802..e12816ea45f6 100644
--- a/pkgs/applications/editors/apostrophe/default.nix
+++ b/pkgs/applications/editors/apostrophe/default.nix
@@ -2,7 +2,7 @@
 , wrapGAppsHook, pkg-config, desktop-file-utils
 , appstream-glib, pythonPackages, glib, gobject-introspection
 , gtk3, webkitgtk, glib-networking, gnome, gspell, texlive
-, shared-mime-info, libhandy, fira, sassc
+, shared-mime-info, libhandy, fira, fira-mono, sassc
 }:
 
 let
@@ -35,7 +35,7 @@ in stdenv.mkDerivation rec {
       --replace 'url("/app/share/fonts/FiraSans-Regular.ttf") format("ttf")'             \
                 'url("${fira}/share/fonts/opentype/FiraSans-Regular.otf") format("otf")' \
       --replace 'url("/app/share/fonts/FiraMono-Regular.ttf") format("ttf")'             \
-                'url("${fira}/share/fonts/opentype/FiraMono-Regular.otf") format("otf")'
+                'url("${fira-mono}/share/fonts/opentype/FiraMono-Regular.otf") format("otf")'
 
     patchShebangs --build build-aux/meson_post_install.py
   '';
