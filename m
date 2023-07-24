From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_qgnomeplatform:_0.8.4_=E2=86=92_0.9.1?=
Date: Mon, 24 Jul 2023 10:22:28 +0000
Message-ID: <245166.patch.64d9f3359483@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166/commits/64d9f3359483f5ea10265e968f36ec9b51628021
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FedoraQt/QGnomePlatform/compare/0.8.4...0.9.1
---
 .../libraries/qgnomeplatform/default.nix      | 11 ++--
 .../qgnomeplatform/hardcode-gsettings.patch   | 53 +++++++++++--------
 2 files changed, 37 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
index b32414f855d0..d3f43b935ec3 100644
--- a/pkgs/development/libraries/qgnomeplatform/default.nix
+++ b/pkgs/development/libraries/qgnomeplatform/default.nix
@@ -9,8 +9,9 @@
 , glib
 , gtk3
 , qtbase
+, qt5
 , qtwayland
-, pantheon
+, cinnamon
 , substituteAll
 , gsettings-desktop-schemas
 , useQt6 ? false
@@ -18,20 +19,21 @@
 
 stdenv.mkDerivation rec {
   pname = "qgnomeplatform";
-  version = "0.8.4";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "FedoraQt";
     repo = "QGnomePlatform";
     rev = version;
-    sha256 = "sha256-DaIBtWmce+58OOhqFG5802c3EprBAtDXhjiSPIImoOM=";
+    sha256 = "sha256-X+iJIbZL4/jKECIg2gTcenjzMA9nMy6gO6rNrAiVsKI=";
   };
 
   patches = [
-    # Hardcode GSettings schema path to avoid crashes from missing schemas
+    # Hardcode GSettings schema path
     (substituteAll {
       src = ./hardcode-gsettings.patch;
       gds_gsettings_path = glib.getSchemaPath gsettings-desktop-schemas;
+      cinnamon_gsettings_path = glib.getSchemaPath cinnamon.cinnamon-desktop;
     })
   ];
 
@@ -46,6 +48,7 @@ stdenv.mkDerivation rec {
     qtbase
     qtwayland
   ] ++ lib.optionals (!useQt6) [
+    qt5.qtquickcontrols2
     adwaita-qt
   ] ++ lib.optionals useQt6 [
     adwaita-qt6
diff --git a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
index 40f7f98f25c7..d52e20043581 100644
--- a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
+++ b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
@@ -1,25 +1,32 @@
-diff --git a/src/common/gnomesettings.cpp b/src/common/gnomesettings.cpp
-index 717cc9b..ee255ea 100644
---- a/src/common/gnomesettings.cpp
-+++ b/src/common/gnomesettings.cpp
-@@ -150,10 +150,18 @@ GnomeSettingsPrivate::GnomeSettingsPrivate(QObject *parent)
-     : GnomeSettings(parent)
-     , m_usePortal(checkUsePortalSupport())
-     , m_canUseFileChooserPortal(!m_usePortal)
--    , m_gnomeDesktopSettings(g_settings_new("org.gnome.desktop.wm.preferences"))
--    , m_settings(g_settings_new("org.gnome.desktop.interface"))
-     , m_fallbackFont(new QFont(QLatin1String("Sans"), 10))
+diff --git a/src/common/gsettingshintprovider.cpp b/src/common/gsettingshintprovider.cpp
+index ed71c56..d49ace4 100644
+--- a/src/common/gsettingshintprovider.cpp
++++ b/src/common/gsettingshintprovider.cpp
+@@ -26,9 +26,9 @@
+ 
+ Q_LOGGING_CATEGORY(QGnomePlatformGSettingsHintProvider, "qt.qpa.qgnomeplatform.gsettingshintprovider")
+ 
+-static GSettings *loadGSettingsSchema(const QString &schema)
++static GSettings *loadGSettingsSchema(const QString &schemaSource, const QString &schema)
+ {
+-    GSettingsSchemaSource *source = g_settings_schema_source_get_default();
++    GSettingsSchemaSource *source = g_settings_schema_source_new_from_directory(schemaSource.toLatin1(), g_settings_schema_source_get_default(), TRUE, nullptr);
+     GSettingsSchema *gschema = nullptr;
+ 
+     gschema = g_settings_schema_source_lookup(source, schema.toLatin1(), TRUE);
+@@ -43,12 +43,12 @@ static GSettings *loadGSettingsSchema(const QString &schema)
+ 
+ GSettingsHintProvider::GSettingsHintProvider(QObject *parent)
+     : HintProvider(parent)
+-    , m_gnomeDesktopSettings(loadGSettingsSchema(QLatin1String("org.gnome.desktop.wm.preferences")))
+-    , m_settings(loadGSettingsSchema(QLatin1String("org.gnome.desktop.interface")))
++    , m_gnomeDesktopSettings(loadGSettingsSchema(QLatin1String("@gds_gsettings_path@"), QLatin1String("org.gnome.desktop.wm.preferences")))
++    , m_settings(loadGSettingsSchema(QLatin1String("@gds_gsettings_path@"), QLatin1String("org.gnome.desktop.interface")))
  {
-+    g_autoptr(GSettingsSchemaSource) schemaSource = nullptr;
-+    g_autoptr(GSettingsSchema) gnomeDesktopSchema = nullptr;
-+    g_autoptr(GSettingsSchema) settingsSchema = nullptr;
-+
-+    schemaSource = g_settings_schema_source_new_from_directory("@gds_gsettings_path@", g_settings_schema_source_get_default(), true, nullptr);
-+    gnomeDesktopSchema = g_settings_schema_source_lookup(schemaSource, "org.gnome.desktop.wm.preferences", false);
-+    m_gnomeDesktopSettings = g_settings_new_full(gnomeDesktopSchema, nullptr, nullptr);
-+    settingsSchema = g_settings_schema_source_lookup(schemaSource, "org.gnome.desktop.interface", false);
-+    m_settings = g_settings_new_full(settingsSchema, nullptr, nullptr);
-+
-     gtk_init(nullptr, nullptr);
+     // Check if this is a Cinnamon session to use additionally a different setting scheme
+     if (qgetenv("XDG_CURRENT_DESKTOP").toLower() == QStringLiteral("x-cinnamon")) {
+-        m_cinnamonSettings = loadGSettingsSchema(QLatin1String("org.cinnamon.desktop.interface"));
++        m_cinnamonSettings = loadGSettingsSchema(QLatin1String("@cinnamon_gsettings_path@"), QLatin1String("org.cinnamon.desktop.interface"));
+     }
  
-     // Set log handler to suppress false GtkDialog warnings
+     // Do not continue on missing GSettings
