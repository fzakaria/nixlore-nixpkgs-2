From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtk-mac-integration: Add patch to disable Carbon components
Date: Thu, 07 Oct 2021 00:11:25 +0000
Message-ID: <140819.patch.64f65330b01b@nixpkgs.nixlore.dev>
In-Reply-To: <140819@nixpkgs.nixlore.dev>
References: <140819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140819/commits/64f65330b01b0a7ea9703f77764470d88425995e
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package fails to build on Apple Silicon (and/or(?) with latest versions of
macOS) with the following error
```
gtk-mac-menu.c:73:10: error: use of undeclared identifier '_eventRef'
  return _eventRef;
         ^
```

Refer: https://gitlab.gnome.org/GNOME/gtk-mac-integration/-/issues/7
Patch taken from: https://github.com/Homebrew/homebrew-core/pull/68450
---
 .../libraries/gtk-mac-integration/default.nix |  2 +
 .../disable-carbon-components.patch           | 58 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/libraries/gtk-mac-integration/disable-carbon-components.patch

diff --git a/pkgs/development/libraries/gtk-mac-integration/default.nix b/pkgs/development/libraries/gtk-mac-integration/default.nix
index f9d41916ecd6..11ab0e621e14 100644
--- a/pkgs/development/libraries/gtk-mac-integration/default.nix
+++ b/pkgs/development/libraries/gtk-mac-integration/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "0sc0m3p8r5xfh5i4d7dg72kfixx9yi4f800y43bszyr88y52jkga";
   };
 
+  patches = [ ./disable-carbon-components.patch ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config gtk-doc gobject-introspection ];
   buildInputs = [ glib ];
   propagatedBuildInputs = [ gtk ];
diff --git a/pkgs/development/libraries/gtk-mac-integration/disable-carbon-components.patch b/pkgs/development/libraries/gtk-mac-integration/disable-carbon-components.patch
new file mode 100644
index 000000000000..493de25ac955
--- /dev/null
+++ b/pkgs/development/libraries/gtk-mac-integration/disable-carbon-components.patch
@@ -0,0 +1,58 @@
+diff --git a/src/Makefile.am b/src/Makefile.am
+index 3180e5e..2915df5 100644
+--- a/src/Makefile.am
++++ b/src/Makefile.am
+@@ -13,11 +13,7 @@ SOURCES = \
+ 	cocoa_menu_item.c				\
+ 	gtkosxapplication_quartz.c		\
+ 	gtkosxapplication.c				\
+-	gtkosx-image.c					\
+-	gtk-mac-dock.c					\
+-	gtk-mac-bundle.c				\
+-	gtk-mac-menu.c					\
+-	gtk-mac-image-utils.c
++	gtkosx-image.c
+
+ HEADER = \
+ 	cocoa_menu.h              \
+@@ -26,12 +22,6 @@ HEADER = \
+ 	GNSMenuBar.h              \
+ 	GNSMenuDelegate.h         \
+ 	GNSMenuItem.h             \
+-	gtk-mac-bundle.h          \
+-	gtk-mac-dock.h            \
+-	gtk-mac-image-utils.h     \
+-	gtk-mac-integration.h     \
+-	gtk-mac-menu.h            \
+-	gtk-mac-private.h         \
+ 	GtkApplicationDelegate.h  \
+ 	GtkApplicationNotify.h    \
+ 	gtkosx-image.h            \
+@@ -45,7 +35,7 @@ libgtkmacintegration_gtk3_la_SOURCES = $(SOURCES)
+ libgtkmacintegration_gtk3_la_CFLAGS = $(GTK3_CFLAGS) -xobjective-c
+ libgtkmacintegration_gtk3_la_OBJCFLAGS = $(GTK3_CFLAGS)
+ libgtkmacintegration_gtk3_la_LIBADD =  $(GTK3_LIBS) -lobjc
+-libgtkmacintegration_gtk3_la_LDFLAGS = -framework Carbon -framework ApplicationServices -version-info $(GTK_MAC_INTEGRATION_LT_VERSION)
++libgtkmacintegration_gtk3_la_LDFLAGS = -framework ApplicationServices -version-info $(GTK_MAC_INTEGRATION_LT_VERSION)
+ endif
+ if WITH_GTK2
+ lib_LTLIBRARIES += libgtkmacintegration-gtk2.la
+@@ -53,16 +43,12 @@ libgtkmacintegration_gtk2_la_SOURCES = $(SOURCES)
+ libgtkmacintegration_gtk2_la_CFLAGS = $(GTK2_CFLAGS) -xobjective-c
+ libgtkmacintegration_gtk2_la_OBJCFLAGS = $(GTK2_CFLAGS)
+ libgtkmacintegration_gtk2_la_LIBADD = $(GTK2_LIBS) -lobjc
+-libgtkmacintegration_gtk2_la_LDFLAGS = -framework Carbon -framework ApplicationServices -version-info $(GTK_MAC_INTEGRATION_LT_VERSION)
++libgtkmacintegration_gtk2_la_LDFLAGS = -framework ApplicationServices -version-info $(GTK_MAC_INTEGRATION_LT_VERSION)
+ endif
+
+ integration_includedir = $(includedir)/gtkmacintegration
+ integration_include_HEADERS =				\
+-	gtk-mac-integration.h				\
+-	gtkosxapplication.h				\
+-	gtk-mac-menu.h					\
+-	gtk-mac-dock.h					\
+-	gtk-mac-bundle.h
++	gtkosxapplication.h
+
+ noinst_PROGRAMS =
+ test_integration_gtk3_CFLAGS =
