From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] gnome3.gnome-shell: disable docs
Date: Sat, 03 Oct 2020 18:18:10 +0000
Message-ID: <99498.patch.317a4fb6fe7b@nixpkgs.nixlore.dev>
In-Reply-To: <99498@nixpkgs.nixlore.dev>
References: <99498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99498/commits/317a4fb6fe7b5463932265c1912d0ad207c66ff0
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/gnome-shell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
index 6a55083a08f2..57f234bb8bd5 100644
--- a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
   pname = "gnome-shell";
   version = "3.38.0";
 
-  outputs = [ "out" "devdoc" ];
+  outputs = [ "out" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
@@ -168,7 +168,7 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags = [
-    "-Dgtk_doc=true"
+    "-Dgtk_doc=false"
   ];
 
   postPatch = ''
