From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evince: add withGnome option (defaults to true on Linux)
Date: Mon, 14 Mar 2022 19:58:37 +0000
Message-ID: <164156.patch.62fed5277fed@nixpkgs.nixlore.dev>
In-Reply-To: <164156@nixpkgs.nixlore.dev>
References: <164156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164156/commits/62fed5277fedabbcd0c0a4199ca6251abecac4d3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a withGnome option (defaults to true on Linux) to the
evince derivation, allowing to compile evince independently of the
rest of gnome.  The withGnome option name is also used by eight other
derivations in nixpkgs.

Although evince is part of the gnome project, its build system
supports compiling it independently from the rest of gnome simply by
disabling thumbnail caching.

Evince is currently the only PDF viewer with form-filling support that
doesn't depend on QT.  Nowadays a lot of unavoidable things like tax
forms require a form-filling PDF viewer.  Since people don't get much
of a choice anymore about having to use a piece of software with this
feature, let's at least allow them to do the job with the smallest
possible set of dependencies.

Checked with nixpkgs-hammer, which did not report any new warnings
introduced by this commit.
---
 pkgs/desktops/gnome/core/evince/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
index d7001853fa6c..97509560d382 100644
--- a/pkgs/desktops/gnome/core/evince/default.nix
+++ b/pkgs/desktops/gnome/core/evince/default.nix
@@ -30,7 +30,7 @@
 , gspell
 , adwaita-icon-theme
 , gsettings-desktop-schemas
-, gnome-desktop
+, withGnome ? stdenv.isLinux, gnome-desktop
 , dbus
 , pantheon
 , python3
@@ -97,7 +97,6 @@ stdenv.mkDerivation rec {
     gdk-pixbuf
     ghostscriptX
     glib
-    gnome-desktop
     gsettings-desktop-schemas
     gspell
     gtk3
@@ -110,6 +109,8 @@ stdenv.mkDerivation rec {
     poppler
     t1lib
     texlive.bin.core # kpathsea for DVI support
+  ] ++ lib.optionals withGnome [
+    gnome-desktop
   ] ++ lib.optionals withLibsecret [
     libsecret
   ] ++ lib.optionals supportXPS [
@@ -132,6 +133,8 @@ stdenv.mkDerivation rec {
     "-Dkeyring=disabled"
   ] ++ lib.optionals (!supportMultimedia) [
     "-Dmultimedia=disabled"
+  ] ++ lib.optionals (!withGnome) [
+    "-Dthumbnail_cache=disabled"
   ];
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
