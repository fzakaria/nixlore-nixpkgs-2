From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] gnome.nautilus: install docs
Date: Thu, 08 Sep 2022 00:05:27 +0000
Message-ID: <190218.patch.5c099fa042d8@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218/commits/5c099fa042d874b638336909b23f9cb5e7f726c7
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/nautilus/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/nautilus/default.nix b/pkgs/desktops/gnome/core/nautilus/default.nix
index 27ec875c8e2f..bdf340edf6cd 100644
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
@@ -36,7 +38,7 @@ stdenv.mkDerivation rec {
   pname = "nautilus";
   version = "43.beta.1";
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
@@ -62,6 +64,8 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    gtk-doc
+    docbook-xsl-nons
     wrapGAppsHook4
   ];
 
@@ -91,6 +95,10 @@ stdenv.mkDerivation rec {
     gtk4
   ];
 
+  mesonFlags = [
+    "-Ddocs=true"
+  ];
+
   preFixup = ''
     gappsWrapperArgs+=(
       # Thumbnailers
