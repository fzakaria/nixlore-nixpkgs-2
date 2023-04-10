From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apostrophe: use fonts from fira-mono
Date: Mon, 10 Apr 2023 06:33:29 +0000
Message-ID: <225545.patch.f50d62955821@nixpkgs.nixlore.dev>
In-Reply-To: <225545@nixpkgs.nixlore.dev>
References: <225545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225545/commits/f50d62955821f57b0cb713a4a738f4e32ffb7f1d
X-GitHub-Login: wegank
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
