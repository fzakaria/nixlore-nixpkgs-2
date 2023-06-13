From: "Alejandro Soto" <alejandro@34project.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oregano: init at 0.84.43
Date: Tue, 13 Jun 2023 03:42:46 +0000
Message-ID: <237470.patch.6cb0d4e423f4@nixpkgs.nixlore.dev>
In-Reply-To: <237470@nixpkgs.nixlore.dev>
References: <237470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237470/commits/6cb0d4e423f478ac7373197cc1290f8052bebdd6
X-GitHub-Login: 3442
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 ++
 .../or/oregano/check-cfg-gio-unix.patch       | 12 +++
 .../fix-selection_changed-type-mismatch.patch | 14 ++++
 pkgs/by-name/or/oregano/package.nix           | 83 +++++++++++++++++++
 4 files changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/or/oregano/check-cfg-gio-unix.patch
 create mode 100644 pkgs/by-name/or/oregano/fix-selection_changed-type-mismatch.patch
 create mode 100644 pkgs/by-name/or/oregano/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b41f0ee6bdf9..87125d4ede19 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -199,6 +199,13 @@
     github = "2hexed";
     githubId = 54501296;
   };
+  _3442 = {
+    name = "Alejandro Soto";
+    email = "alejandro@34project.org";
+    github = "3442";
+    githubId = 31359863;
+    keys = [ { fingerprint = "E142 1858 9D0D 90B5 2B1A  5368 F264 360B 2C09 05A6"; } ];
+  };
   _360ied = {
     name = "Brian Zhu";
     email = "therealbarryplayer@gmail.com";
diff --git a/pkgs/by-name/or/oregano/check-cfg-gio-unix.patch b/pkgs/by-name/or/oregano/check-cfg-gio-unix.patch
new file mode 100644
index 000000000000..a20bf0d18bf9
--- /dev/null
+++ b/pkgs/by-name/or/oregano/check-cfg-gio-unix.patch
@@ -0,0 +1,12 @@
+diff --git a/wscript b/wscript
+index 03de4b3..f64ccc4 100644
+--- a/wscript
++++ b/wscript
+@@ -68,6 +68,7 @@ def configure(conf):
+ 
+ 	conf.check_cfg(atleast_pkgconfig_version='0.26')
+ 	conf.check_cfg(package='glib-2.0', uselib_store='GLIB', args=['glib-2.0 >= 2.44', '--cflags', '--libs'], mandatory=True)
++	conf.check_cfg(package='gio-unix-2.0', uselib_store='GLIB', args=['--cflags', '--libs'], mandatory=True)
+ 	conf.check_cfg(package='gobject-2.0', uselib_store='GOBJECT', args=['--cflags', '--libs'], mandatory=True)
+ 	conf.check_cfg(package='gtk+-3.0', uselib_store='GTK3', args=['gtk+-3.0 >= 3.12', '--cflags', '--libs'], mandatory=True)
+ 	conf.check_cfg(package='libxml-2.0', uselib_store='XML', args=['--cflags', '--libs'], mandatory=True)
diff --git a/pkgs/by-name/or/oregano/fix-selection_changed-type-mismatch.patch b/pkgs/by-name/or/oregano/fix-selection_changed-type-mismatch.patch
new file mode 100644
index 000000000000..5d08641a0f15
--- /dev/null
+++ b/pkgs/by-name/or/oregano/fix-selection_changed-type-mismatch.patch
@@ -0,0 +1,14 @@
+diff --git a/src/sheet/wire-item.c b/src/sheet/wire-item.c
+index 208710c..c97d13e 100644
+--- a/src/sheet/wire-item.c
++++ b/src/sheet/wire-item.c
+@@ -114,7 +114,7 @@ static void wire_item_class_init (WireItemClass *wire_item_class)
+ 	sheet_item_class->moved = wire_item_moved;
+ 	sheet_item_class->paste = wire_item_paste;
+ 	sheet_item_class->is_in_area = is_in_area;
+-	sheet_item_class->selection_changed = selection_changed;
++	sheet_item_class->selection_changed = (void (*)(SheetItem *item)) selection_changed;
+ 	sheet_item_class->place = wire_item_place;
+ 	sheet_item_class->place_ghost = wire_item_place_ghost;
+ }
+-- 
diff --git a/pkgs/by-name/or/oregano/package.nix b/pkgs/by-name/or/oregano/package.nix
new file mode 100644
index 000000000000..f7b500bd362d
--- /dev/null
+++ b/pkgs/by-name/or/oregano/package.nix
@@ -0,0 +1,83 @@
+{
+  fetchFromGitHub,
+  glib,
+  goocanvas2,
+  gnucap,
+  groff,
+  gtk3,
+  gtksourceview3,
+  intltool,
+  libxml2,
+  lib,
+  makeWrapper,
+  ngspice,
+  perl,
+  pkg-config,
+  python3,
+  stdenv,
+  wafHook,
+  wrapGAppsHook,
+  useNgspice ? false,
+}:
+let
+  version = "0.84.43";
+in
+stdenv.mkDerivation {
+  pname = "oregano";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "drahnr";
+    repo = "oregano";
+    tag = "v${version}";
+    hash = "sha256-1GsL0N3O0clqdgkXoPKMhvW+y4Rzg4QSeOA54nH4kz4=";
+  };
+
+  patches = [
+    ./check-cfg-gio-unix.patch
+    ./fix-selection_changed-type-mismatch.patch
+  ];
+
+  buildInputs = [
+    glib
+    goocanvas2
+    gtk3
+    gtksourceview3
+    libxml2
+  ];
+
+  nativeBuildInputs = [
+    groff
+    intltool
+    makeWrapper
+    wafHook
+    perl
+    pkg-config
+    python3
+    wrapGAppsHook
+  ];
+
+  # Force nixpkgs version of waf
+  postPatch = ''
+    rm waf
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/oregano \
+      --suffix PATH : ${lib.makeBinPath [ (if useNgspice then ngspice else gnucap) ]}
+  '';
+
+  meta = {
+    description = "Schematic capture and circuit simulator";
+    longDescription = ''
+      Oregano is an application for schematic capture and simulation of
+      electronic circuits. The actual simulation is performed by Berkeley
+      Spice, GNUcap or the new generation ngspice.
+    '';
+
+    homepage = "https://github.com/drahnr/oregano/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ _3442 ];
+  };
+}
