From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gedit: Move out of GNOME
Date: Wed, 05 Jul 2023 01:09:56 +0000
Message-ID: <241583.patch.0012efe14fee@nixpkgs.nixlore.dev>
In-Reply-To: <241583@nixpkgs.nixlore.dev>
References: <241583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241583/commits/0012efe14fee83dcad2e606ba44bc9bb2a333560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been moved out of GNOME core in favour of gnome-text-editor.
And it is not much of a GNOME app anymore either, using custom gtksourceview fork.
---
 nixos/tests/noto-fonts.nix                    |  2 +-
 .../editors/gedit/correct-gir-lib-path.patch  | 13 +++
 pkgs/applications/editors/gedit/default.nix   | 99 +++++++++++++++++++
 .../apps/gedit/correct-gir-lib-path.patch     | 13 ---
 pkgs/desktops/gnome/apps/gedit/default.nix    | 99 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 pkgs/top-level/all-packages.nix               |  2 +
 7 files changed, 116 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/applications/editors/gedit/correct-gir-lib-path.patch
 create mode 100644 pkgs/applications/editors/gedit/default.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gedit/correct-gir-lib-path.patch
 delete mode 100644 pkgs/desktops/gnome/apps/gedit/default.nix

diff --git a/nixos/tests/noto-fonts.nix b/nixos/tests/noto-fonts.nix
index 0515f16d101c..893522df24fe 100644
--- a/nixos/tests/noto-fonts.nix
+++ b/nixos/tests/noto-fonts.nix
@@ -4,7 +4,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
   nodes.machine = {
     imports = [ ./common/x11.nix ];
-    environment.systemPackages = [ pkgs.gnome.gedit ];
+    environment.systemPackages = [ pkgs.gedit ];
     fonts = {
       enableDefaultFonts = false;
       fonts = with pkgs;[
diff --git a/pkgs/applications/editors/gedit/correct-gir-lib-path.patch b/pkgs/applications/editors/gedit/correct-gir-lib-path.patch
new file mode 100644
index 000000000000..b3689e420669
--- /dev/null
+++ b/pkgs/applications/editors/gedit/correct-gir-lib-path.patch
@@ -0,0 +1,13 @@
+diff --git a/gedit/meson.build b/gedit/meson.build
+index a8683e61a..fc48669f7 100644
+--- a/gedit/meson.build
++++ b/gedit/meson.build
+@@ -191,7 +191,7 @@ libgedit_shared_lib = shared_library(
+   c_args: libgedit_c_args,
+   link_args: libgedit_link_args,
+   install: true,
+-  install_dir: get_option('libdir') / 'gedit',
++  install_dir: get_option('prefix') / get_option('libdir') / 'gedit',
+ )
+ 
+ # GObject Introspection
diff --git a/pkgs/applications/editors/gedit/default.nix b/pkgs/applications/editors/gedit/default.nix
new file mode 100644
index 000000000000..3d79656d2582
--- /dev/null
+++ b/pkgs/applications/editors/gedit/default.nix
@@ -0,0 +1,99 @@
+{ stdenv
+, lib
+, meson
+, fetchurl
+, python3
+, pkg-config
+, gtk3
+, gtk-mac-integration
+, glib
+, amtk
+, tepl
+, libpeas
+, libxml2
+, gtksourceview4
+, gsettings-desktop-schemas
+, wrapGAppsHook
+, gtk-doc
+, docbook-xsl-nons
+, ninja
+, libsoup
+, gnome
+, gspell
+, perl
+, itstool
+, desktop-file-utils
+, vala
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gedit";
+  version = "44.2";
+
+  outputs = [ "out" "devdoc" ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gedit/${lib.versions.major version}/gedit-${version}.tar.xz";
+    sha256 = "O7sbN3XUwnfa9UqqtEsOuDpOsfCfA5GAAEHJ5WiT7BE=";
+  };
+
+  patches = [
+    # We patch gobject-introspection and meson to store absolute paths to libraries in typelibs
+    # but that requires the install_dir is an absolute path.
+    ./correct-gir-lib-path.patch
+  ];
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    itstool
+    libxml2
+    meson
+    ninja
+    perl
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook
+    gtk-doc
+    docbook-xsl-nons
+  ];
+
+  buildInputs = [
+    amtk
+    tepl
+    glib
+    gsettings-desktop-schemas
+    gspell
+    gtk3
+    gtksourceview4
+    libpeas
+    libsoup
+  ] ++ lib.optionals stdenv.isDarwin [
+    gtk-mac-integration
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson/post_install.py
+    chmod +x plugins/externaltools/scripts/gedit-tool-merge.pl
+    patchShebangs build-aux/meson/post_install.py
+    patchShebangs plugins/externaltools/scripts/gedit-tool-merge.pl
+  '';
+
+  # Reliably fails to generate gedit-file-browser-enum-types.h in time
+  enableParallelBuilding = false;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gedit";
+      attrPath = "gnome.gedit";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://wiki.gnome.org/Apps/Gedit";
+    description = "Official text editor of the GNOME desktop environment";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gedit/correct-gir-lib-path.patch b/pkgs/desktops/gnome/apps/gedit/correct-gir-lib-path.patch
deleted file mode 100644
index b3689e420669..000000000000
--- a/pkgs/desktops/gnome/apps/gedit/correct-gir-lib-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/gedit/meson.build b/gedit/meson.build
-index a8683e61a..fc48669f7 100644
---- a/gedit/meson.build
-+++ b/gedit/meson.build
-@@ -191,7 +191,7 @@ libgedit_shared_lib = shared_library(
-   c_args: libgedit_c_args,
-   link_args: libgedit_link_args,
-   install: true,
--  install_dir: get_option('libdir') / 'gedit',
-+  install_dir: get_option('prefix') / get_option('libdir') / 'gedit',
- )
- 
- # GObject Introspection
diff --git a/pkgs/desktops/gnome/apps/gedit/default.nix b/pkgs/desktops/gnome/apps/gedit/default.nix
deleted file mode 100644
index 3d79656d2582..000000000000
--- a/pkgs/desktops/gnome/apps/gedit/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{ stdenv
-, lib
-, meson
-, fetchurl
-, python3
-, pkg-config
-, gtk3
-, gtk-mac-integration
-, glib
-, amtk
-, tepl
-, libpeas
-, libxml2
-, gtksourceview4
-, gsettings-desktop-schemas
-, wrapGAppsHook
-, gtk-doc
-, docbook-xsl-nons
-, ninja
-, libsoup
-, gnome
-, gspell
-, perl
-, itstool
-, desktop-file-utils
-, vala
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gedit";
-  version = "44.2";
-
-  outputs = [ "out" "devdoc" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gedit/${lib.versions.major version}/gedit-${version}.tar.xz";
-    sha256 = "O7sbN3XUwnfa9UqqtEsOuDpOsfCfA5GAAEHJ5WiT7BE=";
-  };
-
-  patches = [
-    # We patch gobject-introspection and meson to store absolute paths to libraries in typelibs
-    # but that requires the install_dir is an absolute path.
-    ./correct-gir-lib-path.patch
-  ];
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    itstool
-    libxml2
-    meson
-    ninja
-    perl
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook
-    gtk-doc
-    docbook-xsl-nons
-  ];
-
-  buildInputs = [
-    amtk
-    tepl
-    glib
-    gsettings-desktop-schemas
-    gspell
-    gtk3
-    gtksourceview4
-    libpeas
-    libsoup
-  ] ++ lib.optionals stdenv.isDarwin [
-    gtk-mac-integration
-  ];
-
-  postPatch = ''
-    chmod +x build-aux/meson/post_install.py
-    chmod +x plugins/externaltools/scripts/gedit-tool-merge.pl
-    patchShebangs build-aux/meson/post_install.py
-    patchShebangs plugins/externaltools/scripts/gedit-tool-merge.pl
-  '';
-
-  # Reliably fails to generate gedit-file-browser-enum-types.h in time
-  enableParallelBuilding = false;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gedit";
-      attrPath = "gnome.gedit";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://wiki.gnome.org/Apps/Gedit";
-    description = "Official text editor of the GNOME desktop environment";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 62af89161e7f..3b827dcb2761 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -150,8 +150,6 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   file-roller = callPackage ./apps/file-roller { };
 
-  gedit = callPackage ./apps/gedit { };
-
   ghex = callPackage ./apps/ghex { };
 
   gnome-boxes = callPackage ./apps/gnome-boxes { };
@@ -263,6 +261,7 @@ lib.makeScope pkgs.newScope (self: with self; {
 #### Legacy aliases. They need to be outside the scope or they will shadow the attributes from parent scope.
 
   empathy = throw "The ‘gnome.empathy’ package was removed as it is unmaintained and no longer launches due to libsoup3 migration."; # added 2023-01-20
+  gedit = pkgs.gedit; # added 2023-07-05
   gnome-desktop = throw "The ‘gnome.gnome-desktop’ alias was removed. Please use ‘pkgs.gnome-desktop’ directly."; # converted to throw on 2022-10-26
   gnome-todo = pkgs.endeavour; # added 2022-07-30
   libgnome-games-support = throw "The ‘gnome.libgnome-games-support’ alias was removed. Please use ‘pkgs.libgnome-games-support’ directly."; # converted to throw on 2022-10-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1e5ba389773..92720220c2c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38945,6 +38945,8 @@ with pkgs;
     guile = guile_2_0;
   };
 
+  gedit = callPackage ../applications/editors/gedit { };
+
   gerbv = callPackage ../applications/science/electronics/gerbv {
     cairo = cairo.override { x11Support = true; };
   };
