From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evince: respect global dbusSupport flag
Date: Mon, 14 Mar 2022 20:09:37 +0000
Message-ID: <164157.patch.2dbc731f4173@nixpkgs.nixlore.dev>
In-Reply-To: <164157@nixpkgs.nixlore.dev>
References: <164157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164157/commits/2dbc731f417347db158d0797cdf43746d0f47c7d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows to compile evince without dbus (-Ddbus=false) if
the dbusSupport attribute is set to false.  This can be done globally
in nixpkgs.conf, and is understood by other packages.  See also PR

For reasons which remain unclear, the process of building the
development documentation (devdocs) fails when -Ddbus=false is passed
to meson.  Let's simply not build the devdocs in this case.

Evince is currently the only PDF viewer with form-filling support that
doesn't depend on QT.  Nowadays a lot of unavoidable things like tax
forms require a form-filling PDF viewer.  Since people don't get much
of a choice anymore about having to use a piece of software with this
feature, let's at least allow them to do the job with the smallest
possible set of dependencies.

Checked with nixpkgs-hammer, which did not report any new warnings
introduced by this commit.
---
 pkgs/desktops/gnome/core/evince/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
index 28406e412844..10d797312a10 100644
--- a/pkgs/desktops/gnome/core/evince/default.nix
+++ b/pkgs/desktops/gnome/core/evince/default.nix
@@ -31,7 +31,6 @@
 , adwaita-icon-theme
 , gsettings-desktop-schemas
 , gnome-desktop
-, dbus
 , pantheon
 , python3
 , texlive
@@ -45,13 +44,14 @@
 , supportXPS ? true # Open XML Paper Specification via libgxps
 , withPantheon ? false
 , withLibsecret ? true
+, dbusSupport ? !stdenv.isDarwin, dbus
 }:
 
 stdenv.mkDerivation rec {
   pname = "evince";
   version = "41.3";
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [ "out" "dev" ] ++ lib.optionals dbusSupport [ "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/evince/${lib.versions.major version}/${pname}-${version}.tar.xz";
@@ -92,7 +92,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     adwaita-icon-theme
     atk
-    dbus # only needed to find the service directory
     djvulibre
     gdk-pixbuf
     ghostscriptX
@@ -110,6 +109,8 @@ stdenv.mkDerivation rec {
     poppler
     t1lib
     texlive.bin.core # kpathsea for DVI support
+  ] ++ lib.optionals dbusSupport [
+    dbus # only needed to find the service directory
   ] ++ lib.optionals withLibsecret [
     libsecret
   ] ++ lib.optionals supportXPS [
@@ -128,6 +129,9 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dnautilus=false"
     "-Dps=enabled"
+  ] ++ lib.optionals (!dbusSupport) [
+    "-Ddbus=false"
+    "-Dgtk_doc=false"  # doc builds break if dbus is disabled
   ] ++ lib.optionals (!withLibsecret) [
     "-Dkeyring=disabled"
   ];
