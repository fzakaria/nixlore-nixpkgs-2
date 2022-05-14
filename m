From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xfce4-dev-tools: use wrapper instead of propagation
Date: Sat, 14 May 2022 21:46:06 +0000
Message-ID: <173065.patch.4db3bcccf544@nixpkgs.nixlore.dev>
In-Reply-To: <173065@nixpkgs.nixlore.dev>
References: <173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173065/commits/4db3bcccf5447675c78b76517f1b8df374fec556
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagation is confusing.

also add a patch to fix cross
---
 .../xfce/core/xfce4-dev-tools/default.nix     | 26 +++++++++++++------
 pkgs/desktops/xfce/mkXfceDerivation.nix       | 12 ++++++---
 2 files changed, 27 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-dev-tools/default.nix b/pkgs/desktops/xfce/core/xfce4-dev-tools/default.nix
index 16c35e6002bf..87bc0b9faae8 100644
--- a/pkgs/desktops/xfce/core/xfce4-dev-tools/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-dev-tools/default.nix
@@ -1,6 +1,8 @@
 { lib
+, stdenv
 , mkXfceDerivation
 , autoreconfHook
+, makeBinaryWrapper
 , libxslt
 , docbook_xsl
 , autoconf
@@ -9,6 +11,7 @@
 , gtk-doc
 , intltool
 , libtool
+, m4
 }:
 
 mkXfceDerivation {
@@ -20,18 +23,25 @@ mkXfceDerivation {
 
   nativeBuildInputs = [
     autoreconfHook
+    makeBinaryWrapper
     libxslt
     docbook_xsl
   ];
 
-  propagatedBuildInputs = [
-    autoconf
-    automake
-    glib
-    gtk-doc
-    intltool
-    libtool
-  ];
+  buildInputs = [ glib ];
+
+  # ../xdt-csource/xdt-csource: cannot execute binary file: Exec format error
+  postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    substituteInPlace Makefile.am \
+    --replace 'xdt-csource \' "xdt-csource" \
+     --replace "  tests" ""
+  '';
+
+  postInstall = ''
+    for b in $out/bin/*; do
+      wrapProgram $b --suffix PATH : ${lib.makeBinPath [ autoconf automake intltool libtool gtk-doc glib m4 ]}
+    done
+  '';
 
   setupHook = ./setup-hook.sh;
 
diff --git a/pkgs/desktops/xfce/mkXfceDerivation.nix b/pkgs/desktops/xfce/mkXfceDerivation.nix
index 261178381e4e..64f26f069663 100644
--- a/pkgs/desktops/xfce/mkXfceDerivation.nix
+++ b/pkgs/desktops/xfce/mkXfceDerivation.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchFromGitLab, pkg-config, xfce4-dev-tools, hicolor-icon-theme, xfce, wrapGAppsHook, gitUpdater }:
+{ lib, stdenv, fetchFromGitLab, pkg-config, xfce4-dev-tools, hicolor-icon-theme, xfce, wrapGAppsHook, gitUpdater
+, autoconf, automake, gettext, libtool, intltool, glib, gtk-doc }:
 
 { category
 , pname
@@ -25,8 +26,13 @@ let
   template = rec {
     inherit pname version;
 
-    nativeBuildInputs = [ pkg-config xfce4-dev-tools wrapGAppsHook ];
-    buildInputs = [ hicolor-icon-theme ];
+    nativeBuildInputs = [ pkg-config xfce4-dev-tools wrapGAppsHook
+      autoconf automake gettext libtool intltool gtk-doc ];
+    buildInputs = [
+      glib
+      hicolor-icon-theme
+      xfce4-dev-tools # for envHooks
+  ];
     configureFlags = [ "--enable-maintainer-mode" ];
 
     src = fetchFromGitLab {
