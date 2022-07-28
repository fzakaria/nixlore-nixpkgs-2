From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-commander: init at 1.14.3
Date: Thu, 28 Jul 2022 15:07:40 +0000
Message-ID: <183362.patch.5bda48a78ee1@nixpkgs.nixlore.dev>
In-Reply-To: <183362@nixpkgs.nixlore.dev>
References: <183362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183362/commits/5bda48a78ee1814ce577cc59c23c13fa6fca1b1c
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Commander is yet another two-pane file manager targeting the GNOME
desktop. In addition to performing the basic filemanager functions the
program is also an FTP-client and it can browse SMB-networks.
---
 .../file-managers/gnome-commander/default.nix | 68 +++++++++++++++++++
 .../gnome-commander/gsettings.patch           | 62 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 132 insertions(+)
 create mode 100644 pkgs/applications/file-managers/gnome-commander/default.nix
 create mode 100644 pkgs/applications/file-managers/gnome-commander/gsettings.patch

diff --git a/pkgs/applications/file-managers/gnome-commander/default.nix b/pkgs/applications/file-managers/gnome-commander/default.nix
new file mode 100644
index 000000000000..6a638e4afabb
--- /dev/null
+++ b/pkgs/applications/file-managers/gnome-commander/default.nix
@@ -0,0 +1,68 @@
+{ stdenv
+, lib
+, fetchurl
+, flex
+, itstool
+, pkg-config
+, libxslt
+, wrapGAppsHook
+, exiv2
+, glib
+, gtk2
+, gvfs
+, libgsf
+, libunique
+, poppler
+, taglib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-commander";
+  version = "1.14.3";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-eNjc5w+5IrKQnPdneDBTsIESE6TWpJs4dVEM86hO/Xs=";
+  };
+
+  nativeBuildInputs = [
+    flex
+    itstool
+    pkg-config
+    libxslt
+    (wrapGAppsHook.override { gtk3 = gtk2; })
+  ];
+
+  buildInputs = [
+    exiv2
+    glib
+    gtk2
+    libgsf
+    libunique
+    poppler
+    taglib
+  ];
+
+  patches = [ ./gsettings.patch ];
+
+  postPatch = ''
+    substituteInPlace data/org.gnome.${pname}.gschema.xml \
+      --replace /usr/local/share/pixmaps/${pname}/mime-icons "$out"/share/pixmaps/${pname}/mime-icons
+  '';
+
+  postInstall = ''
+    substituteInPlace "$out"/share/applications/org.gnome.${pname}.desktop \
+      --replace Exec=${pname} Exec="$out"/bin/${pname}
+
+    mkdir -p -- "$out"/share/icons/hicolor/scalable/apps
+    ln -s -- "$out"/share/pixmaps/${pname}.svg "$out"/share/icons/hicolor/scalable/apps/${pname}.svg
+  '';
+
+  meta = with lib; {
+    homepage = "https://gcmd.github.io/";
+    description = "A powerful file manager for the GNOME desktop environment";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ twz123 ];
+  };
+}
diff --git a/pkgs/applications/file-managers/gnome-commander/gsettings.patch b/pkgs/applications/file-managers/gnome-commander/gsettings.patch
new file mode 100644
index 000000000000..40c2a8be817d
--- /dev/null
+++ b/pkgs/applications/file-managers/gnome-commander/gsettings.patch
@@ -0,0 +1,62 @@
+diff --git a/plugins/fileroller/file-roller-plugin.cc b/plugins/fileroller/file-roller-plugin.cc
+index ff2f14af..77c1b137 100644
+--- a/plugins/fileroller/file-roller-plugin.cc
++++ b/plugins/fileroller/file-roller-plugin.cc
+@@ -93,9 +93,17 @@ static GSettingsSchemaSource* GetGlobalSchemaSource()
+     GSettingsSchemaSource   *global_schema_source;
+     std::string              g_schema_path(PREFIX);
+ 
+-    g_schema_path.append("/share/glib-2.0/schemas");
++    g_schema_path.append("/share/gsettings-schemas/");
++    g_schema_path.append(PACKAGE);
++    g_schema_path.append("-");
++    g_schema_path.append(VERSION);
++    g_schema_path.append("/glib-2.0/schemas");
+ 
+     global_schema_source = g_settings_schema_source_get_default ();
++    if (global_schema_source == nullptr)
++    {
++        g_printerr(_("Could not load default schemas\n"));
++    }
+ 
+     GSettingsSchemaSource *parent = global_schema_source;
+     GError *error = nullptr;
+@@ -111,6 +119,7 @@ static GSettingsSchemaSource* GetGlobalSchemaSource()
+         g_printerr(_("Could not load schemas from %s: %s\n"),
+                    (gchar*) g_schema_path.c_str(), error->message);
+         g_clear_error (&error);
++        return parent;
+     }
+ 
+     return global_schema_source;
+diff --git a/src/gnome-cmd-data.cc b/src/gnome-cmd-data.cc
+index 2d125f5f..7ca3fb79 100644
+--- a/src/gnome-cmd-data.cc
++++ b/src/gnome-cmd-data.cc
+@@ -60,9 +60,17 @@ GSettingsSchemaSource* GnomeCmdData::GetGlobalSchemaSource()
+     GSettingsSchemaSource   *global_schema_source;
+     std::string              g_schema_path(PREFIX);
+ 
+-    g_schema_path.append("/share/glib-2.0/schemas");
++    g_schema_path.append("/share/gsettings-schemas/");
++    g_schema_path.append(PACKAGE);
++    g_schema_path.append("-");
++    g_schema_path.append(VERSION);
++    g_schema_path.append("/glib-2.0/schemas");
+ 
+     global_schema_source = g_settings_schema_source_get_default ();
++    if (global_schema_source == nullptr)
++    {
++        g_printerr(_("Could not load default schemas\n"));
++    }
+ 
+     GSettingsSchemaSource *parent = global_schema_source;
+     GError *error = nullptr;
+@@ -78,6 +86,7 @@ GSettingsSchemaSource* GnomeCmdData::GetGlobalSchemaSource()
+         g_printerr(_("Could not load schemas from %s: %s\n"),
+                    (gchar*) g_schema_path.c_str(), error->message);
+         g_clear_error (&error);
++        return parent;
+     }
+ 
+     return global_schema_source;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06e842477314..ea8487c57547 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6759,6 +6759,8 @@ with pkgs;
 
   gnome-builder = callPackage ../applications/editors/gnome-builder { };
 
+  gnome-commander = callPackage ../applications/file-managers/gnome-commander { };
+
   gnome-desktop = callPackage ../development/libraries/gnome-desktop { };
 
   gnome-feeds = callPackage ../applications/networking/feedreaders/gnome-feeds {};
