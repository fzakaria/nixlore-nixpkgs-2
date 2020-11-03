From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libsForQt5.qgnomeplatform: 0.6.1 -> 0.8.0
Date: Tue, 03 Nov 2020 07:16:55 +0000
Message-ID: <102594.patch.94c272f8687d@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594/commits/94c272f8687df3d51ea349fa437420be1968426b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh gsettings schemas path patch and remove other hooks.
---
 .../libraries/qgnomeplatform/default.nix      | 22 ++++-------
 .../qgnomeplatform/hardcode-gsettings.patch   | 38 +++++++++++++++----
 2 files changed, 38 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
index 4d65c127004e..acd73e09ae0d 100644
--- a/pkgs/development/libraries/qgnomeplatform/default.nix
+++ b/pkgs/development/libraries/qgnomeplatform/default.nix
@@ -7,22 +7,24 @@
 , gtk3
 , glib
 , qtbase
+, cmake
 , qmake
 , qtx11extras
 , pantheon
+, adwaita-qt
 , substituteAll
 , gsettings-desktop-schemas
 }:
 
 mkDerivation rec {
   pname = "qgnomeplatform";
-  version = "0.6.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "FedoraQt";
     repo = "QGnomePlatform";
     rev = version;
-    sha256 = "1mwqg2zk0sfjq54vz2jjahbgi5sxw8rb71h6mgg459wp99mhlqi0";
+    sha256 = "sha256-C/n8i5j0UWfxhP10c4j89U+LrpPozXnam4fIPYMXZAA=";
   };
 
   patches = [
@@ -31,15 +33,11 @@ mkDerivation rec {
       src = ./hardcode-gsettings.patch;
       gds_gsettings_path = glib.getSchemaPath gsettings-desktop-schemas;
     })
-  ] ++ lib.optionals (lib.versionAtLeast qtbase.version "5.15") [
-    (fetchpatch {
-      url = "https://github.com/FedoraQt/QGnomePlatform/commit/c835c9e80cfadd62e01f16591721d2103d28a212.diff";
-      sha256 = "Kcj9w+XorfHd47LYDMTINoStvZbu4MjvSumi3TJu/Vw=";
-    })
   ];
 
   nativeBuildInputs = [
     pkg-config
+    cmake
     qmake
   ];
 
@@ -48,16 +46,10 @@ mkDerivation rec {
     gtk3
     qtbase
     qtx11extras
+    gsettings-desktop-schemas
+    adwaita-qt
   ];
 
-  postPatch = ''
-    # Fix plugin dir
-    substituteInPlace decoration/decoration.pro \
-      --replace "\$\$[QT_INSTALL_PLUGINS]" "$out/$qtPluginPrefix"
-    substituteInPlace theme/theme.pro \
-      --replace "\$\$[QT_INSTALL_PLUGINS]" "$out/$qtPluginPrefix"
-  '';
-
   passthru = {
     updateScript = nix-update-script {
       attrPath = pname;
diff --git a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
index 9b342d7cf832..2a37932e1824 100644
--- a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
+++ b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
@@ -1,13 +1,37 @@
-diff --git a/common/gnomehintssettings.cpp b/common/gnomehintssettings.cpp
-index 9860e57..40fa6ec 100644
---- a/common/gnomehintssettings.cpp
-+++ b/common/gnomehintssettings.cpp
-@@ -80,9 +80,17 @@ void gtkMessageHandler(const gchar *log_domain,
- GnomeHintsSettings::GnomeHintsSettings()
-     : QObject(0)
+diff --git i/cmake/modules/FindGSettingSchemas.cmake w/cmake/modules/FindGSettingSchemas.cmake
+index 6d70a2e..311b63f 100644
+--- i/cmake/modules/FindGSettingSchemas.cmake
++++ w/cmake/modules/FindGSettingSchemas.cmake
+@@ -1,16 +1,7 @@
+ find_package(PkgConfig)
+ 
+-pkg_check_modules(PC_GLIB2 REQUIRED glib-2.0)
+-
+-find_path(GLIB_SCHEMAS_DIR org.gnome.desktop.interface.gschema.xml
+-    HINTS ${PC_GLIB2_PREFIX}/share
+-    PATH_SUFFIXES glib-2.0/schemas)
+-
+-if (GLIB_SCHEMAS_DIR)
+-    set(GSettingSchemas_FOUND true)
+-else()
+-    set(GSettingSchemas_FOUND false)
+-endif()
++set(GLIB_SCHEMAS_DIR, "@gds_gsettings_path@")
++set(GSettingSchemas_FOUND true)
+ 
+ include(FindPackageHandleStandardArgs)
+ find_package_handle_standard_args(GSettingSchemas
+diff --git i/src/common/gnomesettings.cpp w/src/common/gnomesettings.cpp
+index e35fb85..2bcfb3a 100644
+--- i/src/common/gnomesettings.cpp
++++ w/src/common/gnomesettings.cpp
+@@ -145,10 +145,18 @@ GnomeSettingsPrivate::GnomeSettingsPrivate(QObject *parent)
+     : GnomeSettings(parent)
      , m_usePortal(checkUsePortalSupport())
+     , m_canUseFileChooserPortal(!m_usePortal)
 -    , m_gnomeDesktopSettings(g_settings_new("org.gnome.desktop.wm.preferences"))
 -    , m_settings(g_settings_new("org.gnome.desktop.interface"))
+     , m_fallbackFont(new QFont(QLatin1String("Sans"), 10))
  {
 +    g_autoptr(GSettingsSchemaSource) schemaSource = nullptr;
 +    g_autoptr(GSettingsSchema) gnomeDesktopSchema = nullptr;
