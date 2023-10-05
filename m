From: "Krusl Lee" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] new file: accept-mime-text-xml.patch modified: default.nix modified: installed-tests-path.patch
Date: Thu, 05 Oct 2023 12:25:32 +0000
Message-ID: <259176.patch.d21c86b7c44b@nixpkgs.nixlore.dev>
In-Reply-To: <259176@nixpkgs.nixlore.dev>
References: <259176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259176/commits/d21c86b7c44bb6c269791328e1200cd899c616aa
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libxmlb/accept-mime-text-xml.patch        | 24 +++++++++++++++++++
 .../development/libraries/libxmlb/default.nix |  7 ++++--
 .../libxmlb/installed-tests-path.patch        | 16 ++++++++-----
 3 files changed, 39 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/libraries/libxmlb/accept-mime-text-xml.patch

diff --git a/pkgs/development/libraries/libxmlb/accept-mime-text-xml.patch b/pkgs/development/libraries/libxmlb/accept-mime-text-xml.patch
new file mode 100644
index 000000000000..cf91e6c82ab6
--- /dev/null
+++ b/pkgs/development/libraries/libxmlb/accept-mime-text-xml.patch
@@ -0,0 +1,24 @@
+From d7a8aaac8acffb38cebba68c6008e8fd01a38a60 Mon Sep 17 00:00:00 2001
+From: peigongdsd <51317171+peigongdsd@users.noreply.github.com>
+Date: Thu, 5 Oct 2023 19:04:45 +0800
+Subject: [PATCH] Accept text/xml as an alternative to application/xml
+
+---
+ src/xb-builder-source.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/xb-builder-source.c b/src/xb-builder-source.c
+index 1ac3474..fa772ca 100644
+--- a/src/xb-builder-source.c
++++ b/src/xb-builder-source.c
+@@ -467,6 +467,10 @@ xb_builder_source_get_istream(XbBuilderSource *self, GCancellable *cancellable,
+ 			return NULL;
+ 		if (g_strcmp0(content_type, "application/xml") == 0)
+ 			break;
++		/* Also accept the text/xml alias, just in case the user’s content-type database is slightly broken
++		 * (application/xml should normally be what’s used): */
++		if (g_strcmp0(content_type, "text/xml") == 0)
++			break;
+ 
+ 		/* convert the stream */
+ 		item = xb_builder_source_get_adapter_by_mime(self, content_type);
diff --git a/pkgs/development/libraries/libxmlb/default.nix b/pkgs/development/libraries/libxmlb/default.nix
index 2a1f0941f4db..ada4c2c289a8 100644
--- a/pkgs/development/libraries/libxmlb/default.nix
+++ b/pkgs/development/libraries/libxmlb/default.nix
@@ -13,11 +13,12 @@
 , shared-mime-info
 , nixosTests
 , xz
+, zstd
 }:
 
 stdenv.mkDerivation rec {
   pname = "libxmlb";
-  version = "0.3.10";
+  version = "0.3.14";
 
   outputs = [ "out" "lib" "dev" "devdoc" "installedTests" ];
 
@@ -25,11 +26,12 @@ stdenv.mkDerivation rec {
     owner = "hughsie";
     repo = "libxmlb";
     rev = version;
-    sha256 = "sha256-uitnVqR2VVNAf8H1Q/u6LezhvfQJ/G2bE0Dv9dyP8+A=";
+    sha256 = "sha256-lpVXl/n/ecDLbbLQg9T+o4GdGZM7pNXGYTyVogNCl2E=";
   };
 
   patches = [
     ./installed-tests-path.patch
+    ./accept-mime-text-xml.patch
   ];
 
   nativeBuildInputs = [
@@ -47,6 +49,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     xz
+    zstd
   ];
 
   mesonFlags = [
diff --git a/pkgs/development/libraries/libxmlb/installed-tests-path.patch b/pkgs/development/libraries/libxmlb/installed-tests-path.patch
index 0e74d131b2e8..94038feaee6c 100644
--- a/pkgs/development/libraries/libxmlb/installed-tests-path.patch
+++ b/pkgs/development/libraries/libxmlb/installed-tests-path.patch
@@ -1,24 +1,28 @@
 diff --git a/meson.build b/meson.build
-index c98e1a7..025d9c8 100644
+index 4a3ebde..0eb737d 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -110,8 +110,8 @@ else
-   prefix = get_option('prefix')
+@@ -123,8 +123,10 @@ else
    datadir = join_paths(prefix, get_option('datadir'))
+   bindir = join_paths(prefix, get_option('bindir'))
    libexecdir = join_paths(prefix, get_option('libexecdir'))
 -  installed_test_bindir = join_paths(libexecdir, 'installed-tests', meson.project_name())
 -  installed_test_datadir = join_paths(datadir, 'installed-tests', meson.project_name())
++  #installed_test_bindir = join_paths(libexecdir, 'installed-tests', meson.project_name())
++  #installed_test_datadir = join_paths(datadir, 'installed-tests', meson.project_name())
 +  installed_test_bindir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', meson.project_name())
 +  installed_test_datadir = join_paths(get_option('installed_test_prefix'), 'share', 'installed-tests', meson.project_name())
  endif
+ mandir = join_paths(prefix, get_option('mandir'))
  
- gio = dependency('gio-2.0', version : '>= 2.45.8')
 diff --git a/meson_options.txt b/meson_options.txt
-index 54ab698..8a7122a 100644
+index bb5abda..be41349 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
-@@ -3,3 +3,4 @@ option('introspection', type : 'boolean', value : true, description : 'generate
+@@ -3,4 +3,5 @@ option('introspection', type : 'boolean', value : true, description : 'generate
  option('tests', type : 'boolean', value : true, description : 'enable tests')
  option('stemmer', type : 'boolean', value : false, description : 'enable stemmer support')
  option('cli', type : 'boolean', value : true, description : 'build and install the xb-tool CLI')
 +option('installed_test_prefix', type: 'string', value: '', description: 'Prefix for installed tests')
+ option('zstd', type : 'boolean', value : true, description : 'enable zstd support')
+
