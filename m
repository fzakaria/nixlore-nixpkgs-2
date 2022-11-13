From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gupnp: 1.4.3 -> 1.6.1
Date: Sun, 13 Nov 2022 14:25:22 +0000
Message-ID: <201036.patch.8c29c86e36de@nixpkgs.nixlore.dev>
In-Reply-To: <201036@nixpkgs.nixlore.dev>
References: <201036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201036/commits/8c29c86e36de1c348d3464f5145b23b3237d0062
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...eclare-header-dependencies-as-public.patch | 55 -------------------
 pkgs/development/libraries/gupnp/default.nix  | 32 +++++------
 2 files changed, 14 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/development/libraries/gupnp/0001-pkg-config-Declare-header-dependencies-as-public.patch

diff --git a/pkgs/development/libraries/gupnp/0001-pkg-config-Declare-header-dependencies-as-public.patch b/pkgs/development/libraries/gupnp/0001-pkg-config-Declare-header-dependencies-as-public.patch
deleted file mode 100644
index 46a2dae382d2..000000000000
--- a/pkgs/development/libraries/gupnp/0001-pkg-config-Declare-header-dependencies-as-public.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From a3461f69222ef23b2edd411c5fc8daefea556a2c Mon Sep 17 00:00:00 2001
-From: Jan Tojnar <jtojnar@gmail.com>
-Date: Wed, 20 Oct 2021 20:55:29 +0200
-Subject: [PATCH] pkg-config: Declare header dependencies as public
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-The headers include libsoup and libxml2 headers but those libraries are only
-listed in Requires.private. This does not matter for upstream pkg-config
-because it uses Cflags from libraries in Requires.private as well but as our
-pkg-config is patched to only use Requires.private for static linking.
-
-Let’s add libsoup-2.4 and libxml-2.0 to Requires rather than Requires.private
-to make the reverse dependencies correctly find their headers.
----
- libgupnp/meson.build | 2 +-
- meson.build          | 3 ++-
- 2 files changed, 3 insertions(+), 2 deletions(-)
-
-diff --git a/libgupnp/meson.build b/libgupnp/meson.build
-index cb8a102..5fda9d8 100644
---- a/libgupnp/meson.build
-+++ b/libgupnp/meson.build
-@@ -129,7 +129,7 @@ pkg.generate(
-     libgupnp,
-     subdirs: 'gupnp-1.2',
-     name : 'gupnp-1.2',
--    requires : ['glib-2.0', 'gio-2.0', 'gssdp-1.2'],
-+    requires : ['glib-2.0', 'gio-2.0', 'gssdp-1.2', 'libsoup-2.4 >= ' + libsoup_version, 'libxml-2.0'],
-     description : 'GObject-based UPnP library',
-     version : meson.project_version(),
-     filebase : 'gupnp-1.2'
-diff --git a/meson.build b/meson.build
-index 3790bcf..c96a983 100644
---- a/meson.build
-+++ b/meson.build
-@@ -25,12 +25,13 @@ gssdp_dep = dependency('gssdp-1.2', version : '>= 1.3.0', default_options: ['sni
- 
- gio_unix = dependency('gio-unix-2.0', version: '>= 2.44', required: host_machine.system() != 'windows')
- 
-+libsoup_version = '2.48.0'
- dependencies = [
-     dependency('glib-2.0', version : '>= ' + glib_version),
-     dependency('gio-2.0', version : '>= ' + glib_version),
-     dependency('gmodule-2.0', version : '>= ' + glib_version),
-     dependency('gobject-2.0', version : '>= ' + glib_version),
--    dependency('libsoup-2.4', version : '>= 2.48.0'),
-+    dependency('libsoup-2.4', version : '>= ' + libsoup_version),
-     gssdp_dep,
-     dependency('libxml-2.0'),
- ]
--- 
-2.33.0
-
diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
index 34634ddf5fb5..3c589cc6d0a2 100644
--- a/pkgs/development/libraries/gupnp/default.nix
+++ b/pkgs/development/libraries/gupnp/default.nix
@@ -6,34 +6,31 @@
 , pkg-config
 , gobject-introspection
 , vala
-, gtk-doc
-, docbook_xsl
-, docbook_xml_dtd_412
-, docbook_xml_dtd_45
+, libxslt
+, gi-docgen
 , glib
 , gssdp
-, libsoup
+, libsoup_3
 , libxml2
 , libuuid
 , gnome
+, python3
 }:
 
 stdenv.mkDerivation rec {
   pname = "gupnp";
-  version = "1.4.4";
+  version = "1.6.1";
 
-  outputs = [ "out" "dev" ]
-    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
+  outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gupnp/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-N2GxXLBjYh+Efz7/t9djfwMXUA/Ka9oeGQT3OSF1Ch8=";
+    sha256 = "sha256-hTgUUtKvlbjhSyTUqYljPQ2DzYjRJy8nzLJBbMyDbUc=";
   };
 
-  patches = [
-    # Bring .pc file in line with our patched pkg-config.
-    ./0001-pkg-config-Declare-header-dependencies-as-public.patch
-  ];
+  postPatch = ''
+    patchShebangs subprojects/gi-docgen/gi-docgen.py
+  '';
 
   depsBuildBuild = [
     pkg-config
@@ -45,10 +42,9 @@ stdenv.mkDerivation rec {
     pkg-config
     gobject-introspection
     vala
-    gtk-doc
-    docbook_xsl
-    docbook_xml_dtd_412
-    docbook_xml_dtd_45
+    libxslt
+    gi-docgen
+    (python3.withPackages (p: with p; [ jinja2 markdown markupsafe pygments toml typogrify ]))
   ];
 
   buildInputs = [
@@ -58,7 +54,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     glib
     gssdp
-    libsoup
+    libsoup_3
     libxml2
   ];
 
