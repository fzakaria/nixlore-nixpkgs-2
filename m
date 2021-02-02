From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] planner: remove
Date: Tue, 02 Feb 2021 08:55:50 +0000
Message-ID: <111637.patch.8d5b2d3dfd81@nixpkgs.nixlore.dev>
In-Reply-To: <111637@nixpkgs.nixlore.dev>
References: <111637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111637/commits/8d5b2d3dfd811161d24f176e14adc248912fcf6b
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/planner/default.nix | 79 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 1 insertion(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/office/planner/default.nix

diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
deleted file mode 100644
index f0237c4cecff..000000000000
--- a/pkgs/applications/office/planner/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ lib, stdenv
-, fetchFromGitLab
-, pkg-config
-, intltool
-, automake111x
-, autoconf
-, libtool
-, gnome2
-, libxslt
-, python2
-}:
-
-let version = "unstable-2019-02-13";
-
-in stdenv.mkDerivation {
-  pname = "planner";
-  inherit version;
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "planner";
-    rev = "76d31defae4979aa51dd37e8888f61e9a6a51367";
-    sha256 = "0lbch4drg6005216hgcys93rq92p7zd20968x0gk254kckd9ag5w";
-  };
-
-  nativeBuildInputs = with gnome2; [
-    pkg-config
-    intltool
-    automake111x
-    autoconf
-    libtool
-    gnome-common
-    gtk-doc
-    scrollkeeper
-  ];
-
-  buildInputs = with gnome2; [
-    GConf
-    gtk
-    libgnomecanvas
-    libgnomeui
-    libglade
-    libxslt
-    python2.pkgs.pygtk
-  ];
-
-  # glib-2.62 deprecations
-  NIX_CFLAGS_COMPILE = "-DGLIB_DISABLE_DEPRECATION_WARNINGS";
-
-  preConfigure = "./autogen.sh";
-  configureFlags = [
-    "--enable-python"
-    "--enable-python-plugin"
-    ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://wiki.gnome.org/Apps/Planner";
-    description = "Project management application for GNOME";
-    longDescription = ''
-      Planner is the GNOME project management tool.
-      Its goal is to be an easy-to-use no-nonsense cross-platform
-      project management application.
-
-      Planner is a GTK application written in C and licensed under the
-      GPLv2 or any later version. It can store its data in either xml
-      files or in a postgresql database. Projects can also be printed
-      to PDF or exported to HTML for easy viewing from any web browser.
-
-      Planner was originally created by Richard Hult and Mikael Hallendal
-      at Imendio.
-    '';
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ rasendubi amiloradovsky ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b69909f1d738..bb2fb36bb5b3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -491,6 +491,7 @@ mapAliases ({
   piwik = matomo; # added 2018-01-16
   pkgconfig = pkg-config; # added 2018-02-02, moved to aliases.nix 2021-01-18
   pkgconfigUpstream = pkg-configUpstream; # added 2018-02-02
+  planner = throw "planner has been removed from nixpkgs, as it is no longer developed and still uses python2/PyGTK."; # added 2021-02-02
   pltScheme = racket; # just to be sure
   plexpy = tautulli; # plexpy got renamed to tautulli, added 2019-02-22
   pmtools = acpica-tools; # added 2018-11-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6df1b6a4744a..90502ba65b6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23755,8 +23755,6 @@ in
 
   plank = callPackage ../applications/misc/plank { };
 
-  planner = callPackage ../applications/office/planner { };
-
   playonlinux = callPackage ../applications/misc/playonlinux {
      stdenv = stdenv_32bit;
   };
