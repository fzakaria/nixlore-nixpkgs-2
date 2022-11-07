From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_lasem:_0.4.4_=E2=86=92_0.7.0?=
Date: Mon, 07 Nov 2022 19:05:04 +0000
Message-ID: <200071.patch.cc93d68543a8@nixpkgs.nixlore.dev>
In-Reply-To: <200071@nixpkgs.nixlore.dev>
References: <200071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200071/commits/cc93d68543a8d98311fc0f574e26a1e84ebf420f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mjakeman/lasem/compare/LASEM_0_4_4...LASEM_0_7_0

New upstream.

Ruby mathematical tested with

wget https://github.com/asciidoctor/asciidoctor-mathematical/raw/master/sample.adoc
nix shell .#asciidoctor-with-extensions -c asciidoctor -r asciidoctor-mathematical -a mathematical-format=svg sample.adoc
---
 pkgs/development/libraries/lasem/default.nix  | 69 +++++++++++++++----
 .../ruby-modules/gem-config/default.nix       |  2 +-
 2 files changed, 56 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/lasem/default.nix b/pkgs/development/libraries/lasem/default.nix
index 2905dad0d86e..e1be3b26fc2b 100644
--- a/pkgs/development/libraries/lasem/default.nix
+++ b/pkgs/development/libraries/lasem/default.nix
@@ -1,36 +1,51 @@
 { stdenv
+, fetchFromGitHub
 , lib
-, fetchurl
 , pkg-config
-, intltool
+, meson
+, ninja
 , bison
 , flex
 , gobject-introspection
+, gi-docgen
 , glib
 , gdk-pixbuf
 , libxml2
 , cairo
 , pango
-, gnome
+, librsvg
+, gtk4
+, gitUpdater
+, goffice
+, makeFontsConf
 }:
 
 stdenv.mkDerivation rec {
   pname = "lasem";
-  version = "0.4.4";
+  version = "0.7.0";
 
-  outputs = [ "bin" "out" "dev" "man" "doc" "devdoc" ];
+  outputs = [ "bin" "out" "dev" "man" "devdoc" ];
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0fds3fsx84ylsfvf55zp65y8xqjj5n8gbhcsk02vqglivk7izw4v";
+  src = fetchFromGitHub {
+    owner = "mjakeman";
+    repo = "lasem";
+    rev = "LASEM_${lib.replaceStrings [ "." ] [ "_"] version}";
+    sha256 = "qM0e6xUhYOUSnsemaXhscAhKKHUL0q+cmqvgM15FedU=";
   };
 
   nativeBuildInputs = [
     pkg-config
-    intltool
+    meson
+    ninja
     bison
     flex
     gobject-introspection
+    gi-docgen
+  ];
+
+  buildInputs = [
+    # For the demo.
+    gtk4
   ];
 
   propagatedBuildInputs = [
@@ -41,19 +56,45 @@ stdenv.mkDerivation rec {
     pango
   ];
 
-  enableParallelBuilding = true;
+  checkInputs = [
+    librsvg
+  ];
+
+  mesonFlags = [
+    "-Ddocs=enabled"
+  ];
+
   doCheck = true;
+  separateDebugInfo = true;
+
+  # Test complains “Fontconfig error: Cannot load default config file”
+  FONTCONFIG_FILE = makeFontsConf {
+    fontDirectories = [ ];
+  };
+
+  preCheck = ''
+    # Test complains “Fontconfig error: No writable cache directories”
+    export HOME="$TMPDIR"
+  '';
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+
+    # Not part of bin, since it depends on GTK.
+    moveToOutput "bin/lsm-demo" "$devdoc"
+  '';
 
   passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      versionPolicy = "odd-unstable";
+    updateScript = gitUpdater { };
+    tests = {
+      inherit goffice;
     };
   };
 
   meta = with lib; {
     description = "SVG and MathML rendering library";
-    homepage = "https://wiki.gnome.org/Projects/Lasem";
+    homepage = "https://github.com/mjakeman/lasem";
     license = licenses.gpl2Plus;
     maintainers = teams.gnome.members;
     platforms = platforms.unix;
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 2885eeb04119..d579eb4950f7 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -436,7 +436,7 @@ in
       soPath="$out/${ruby.gemPath}/gems/mathematical-${attrs.version}/lib/mathematical/mathematical.so"
       rpath="$(patchelf --print-rpath "$soPath")"
       patchelf --set-rpath "${lib.makeLibraryPath [ lasem glib cairo ]}:$rpath" "$soPath"
-      patchelf --replace-needed liblasem.so liblasem-0.4.so "$soPath"
+      patchelf --replace-needed liblasem.so liblasem-0.7.so "$soPath"
     '';
   };
 
