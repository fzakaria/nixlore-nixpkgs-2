From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/47] deepin.deepin-icon-theme: 2020.05.21 -> 2020.07.24
Date: Tue, 07 Jul 2020 19:36:11 +0000
Message-ID: <92625.patch.6c9ccb506fe7@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/6c9ccb506fe7964470df843196c844f118fdf212
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-icon-theme/default.nix      | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-icon-theme/default.nix b/pkgs/desktops/deepin/deepin-icon-theme/default.nix
index b56b219faffa..08f3a419adbd 100644
--- a/pkgs/desktops/deepin/deepin-icon-theme/default.nix
+++ b/pkgs/desktops/deepin/deepin-icon-theme/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-icon-theme";
-  version = "2020.05.21";
+  version = "2020.07.24";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0b1s6kf0q804zbbghly981wzacy1spi8168shf3x8w95rqj6463p";
+    sha256 = "1549h0jj7l32v1cn1xjxniir52qn2ssi5lnq8pm5k3x8qclihzhq";
   };
 
   nativeBuildInputs = [
@@ -30,27 +30,33 @@ stdenv.mkDerivation rec {
 
   dontDropIconThemeCache = true;
 
-  buildTargets = "all hicolor-links";
-
   postPatch = ''
     # fix: hicolor links should follow the deepin -> bloom naming change
     # https://github.com/linuxdeepin/deepin-icon-theme/pull/24
     substituteInPlace tools/hicolor.links --replace deepin bloom
 
-    substituteInPlace Sea/index.theme --replace Inherits=deepin Inherits=bloom
+    # fix: update the parent theme name
+    for f in Sea/index.theme bloom-{dark,fantacy}/cursor.theme ; do
+      substituteInPlace $f --replace Inherits=deepin Inherits=bloom
+    done
   '';
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share/icons
-    cp -vai bloom* Sea $out/share/icons
+    cp -a bloom* Sea $out/share/icons
+
+    # TODO: bloom-classic fails building the cache
+    rm -rf $out/share/icons/bloom-classic
 
-    for theme in $out/share/icons/*; do
+    #for theme in $out/share/icons/{bloom{,-dark,-classic,-classic-dark},Sea}; do
+    for theme in $out/share/icons/{bloom{,-dark,-classic-dark},Sea}; do
+      echo ========= $theme
       gtk-update-icon-cache $theme
     done
 
-    cp -vai usr/share/icons/hicolor $out/share/icons
+    cp -a usr/share/icons/hicolor $out/share/icons
 
     runHook postInstall
   '';
