From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] organicmaps: 2021.12.01-4-android -> 2022.02.19-1-android
Date: Sun, 16 May 2021 16:42:50 +0000
Message-ID: <123259.patch.1b227969560d@nixpkgs.nixlore.dev>
In-Reply-To: <123259@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259/commits/1b227969560d29f287e23ef22bd3d9a53b22eb76
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/organicmaps/default.nix | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index 6507e23c27f7..aa8254517707 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -2,35 +2,40 @@
 , mkDerivation
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , ninja
 , pkg-config
 , which
 , python3
+, rsync
 , makeWrapper
 , qtbase
 , qtsvg
 , libGLU
 , libGL
 , zlib
+, icu
+, freetype
 }:
 
 mkDerivation rec {
   pname = "organicmaps";
-  version = "2021.12.01-4-android";
+  version = "2022.02.19-1-android";
 
   src = fetchFromGitHub {
     owner = "organicmaps";
     repo = "organicmaps";
     rev = version;
-    sha256 = "sha256-1PS9vQ8KPi68MYv3TyeKE430KZb+sxuffeeltKePTQg=";
+    sha256 = "sha256-ABjj0AQanev1ekALDwjbFWC5LIc8Km7PGtvn7DpmcWk=";
     fetchSubmodules = true;
   };
 
-  # Disable certificate check. It's dependent on time
   postPatch = ''
+    # Disable certificate check. It's dependent on time
     echo "exit 0" > tools/unix/check_cert.sh
+
+    # crude fix for https://github.com/organicmaps/organicmaps/issues/1862
+    echo "echo ${lib.replaceStrings ["." "-" "android"] ["" "" ""] version}" > tools/unix/version.sh
   '';
 
   nativeBuildInputs = [
@@ -39,6 +44,7 @@ mkDerivation rec {
     pkg-config
     which
     python3
+    rsync
     makeWrapper
   ];
 
@@ -49,6 +55,8 @@ mkDerivation rec {
     libGLU
     libGL
     zlib
+    icu
+    freetype
   ];
 
   # Yes, this is PRE configure. The configure phase uses cmake
@@ -56,8 +64,6 @@ mkDerivation rec {
     bash ./configure.sh
   '';
 
-  NIX_LDFLAGS = "-lGL";
-
   postInstall = ''
     install -Dm755 OMaps $out/bin/OMaps
     # Tell the program that the read-only and the read-write data locations
@@ -67,14 +73,10 @@ mkDerivation rec {
       --add-flags '-data_path "''${XDG_DATA_HOME:-''${HOME}/.local/share}/OMaps"' \
       --run 'mkdir -p "''${XDG_DATA_HOME:-''${HOME}/.local/share}/OMaps"'
 
-    mkdir $out/share/organicmaps
+    mkdir -p $out/share/organicmaps
     cp -r ../data $out/share/organicmaps/data
     install -Dm644 ../qt/res/logo.png $out/share/icons/hicolor/96x96/apps/organicmaps.png
     install -Dm644 ../qt/res/OrganicMaps.desktop $out/share/applications/OrganicMaps.desktop
-
-    # Part of the vendored expat package. OMaps only needs the library, so we
-    # delete this to avoid conflicts with the system's expat.
-    rm $out/bin/xmlwf
   '';
 
   meta = with lib; {
