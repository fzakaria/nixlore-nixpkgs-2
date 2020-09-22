From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] materia-theme: 20190912 -> 20200916
Date: Tue, 22 Sep 2020 01:01:53 +0000
Message-ID: <98434.patch.e388dd8542e2@nixpkgs.nixlore.dev>
In-Reply-To: <98434@nixpkgs.nixlore.dev>
References: <98434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98434/commits/e388dd8542e29b623755103c2e2e36268ce519f2
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/materia-theme/default.nix | 29 +++++++++++-----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/data/themes/materia-theme/default.nix b/pkgs/data/themes/materia-theme/default.nix
index 6e658330e59a..b5c13960be27 100644
--- a/pkgs/data/themes/materia-theme/default.nix
+++ b/pkgs/data/themes/materia-theme/default.nix
@@ -1,29 +1,29 @@
 { stdenv
 , fetchFromGitHub
+, meson
+, ninja
+, sassc
 , gnome3
-, glib
-, libxml2
 , gtk-engine-murrine
 , gdk-pixbuf
 , librsvg
-, bc
 }:
 
 stdenv.mkDerivation rec {
   pname = "materia-theme";
-  version = "20190912";
+  version = "20200916";
 
   src = fetchFromGitHub {
     owner = "nana-4";
     repo = pname;
     rev = "v${version}";
-    sha256 = "07vbql1y9jfd0m34lw1674cfr6217dzg3irk0450kny8sjrrj6dx";
+    sha256 = "0qaxxafsn5zd2ysgr0jyv5j73360mfdmxyd55askswlsfphssn74";
   };
 
   nativeBuildInputs = [
-    glib
-    libxml2
-    bc
+    meson
+    ninja
+    sassc
   ];
 
   buildInputs = [
@@ -38,19 +38,18 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  installPhase = ''
-    patchShebangs install.sh
-    sed -i install.sh \
-      -e "s|if .*which gnome-shell.*;|if true;|" \
-      -e "s|CURRENT_GS_VERSION=.*$|CURRENT_GS_VERSION=${stdenv.lib.versions.majorMinor gnome3.gnome-shell.version}|"
-    ./install.sh --dest $out/share/themes
+  mesonFlags = [
+    "-Dgnome_shell_version=${stdenv.lib.versions.majorMinor gnome3.gnome-shell.version}"
+  ];
+
+  postInstall = ''
     rm $out/share/themes/*/COPYING
   '';
 
   meta = with stdenv.lib; {
     description = "Material Design theme for GNOME/GTK based desktop environments";
     homepage = "https://github.com/nana-4/materia-theme";
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
     platforms = platforms.all;
     maintainers = [ maintainers.mounium ];
   };
