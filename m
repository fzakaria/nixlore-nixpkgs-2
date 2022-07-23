From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] gnome.nautilus: install docs
Date: Sat, 23 Jul 2022 17:37:59 +0000
Message-ID: <182618.patch.8ecf9026cc87@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618/commits/8ecf9026cc87683cf565f62cf64aff4232e1ab09
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/nautilus/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/nautilus/default.nix b/pkgs/desktops/gnome/core/nautilus/default.nix
index 7a82855981a8..3e9b88883b42 100644
--- a/pkgs/desktops/gnome/core/nautilus/default.nix
+++ b/pkgs/desktops/gnome/core/nautilus/default.nix
@@ -4,6 +4,8 @@
 , meson
 , ninja
 , pkg-config
+, gtk-doc
+, docbook-xsl-nons
 , gettext
 , libxml2
 , desktop-file-utils
@@ -37,7 +39,7 @@ stdenv.mkDerivation rec {
   pname = "nautilus";
   version = "43.beta.1";
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
@@ -63,6 +65,8 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    gtk-doc
+    docbook-xsl-nons
     wrapGAppsHook4
   ];
 
@@ -93,6 +97,10 @@ stdenv.mkDerivation rec {
     gtk4
   ];
 
+  mesonFlags = [
+    "-Ddocs=true"
+  ];
+
   preFixup = ''
     gappsWrapperArgs+=(
       # Thumbnailers
