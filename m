From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-commander: init at 1.10.3
Date: Thu, 16 Jul 2020 07:50:54 +0000
Message-ID: <93234.patch.7f35becac26a@nixpkgs.nixlore.dev>
In-Reply-To: <93234@nixpkgs.nixlore.dev>
References: <93234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93234/commits/7f35becac26a9b654eaf1e9cd6abacf1a97aac3f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/gnome-commander/default.nix          | 74 +++++++++++++++++++
 .../misc/gnome-commander/fix-paths.patch      | 26 +++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 102 insertions(+)
 create mode 100644 pkgs/applications/misc/gnome-commander/default.nix
 create mode 100644 pkgs/applications/misc/gnome-commander/fix-paths.patch

diff --git a/pkgs/applications/misc/gnome-commander/default.nix b/pkgs/applications/misc/gnome-commander/default.nix
new file mode 100644
index 000000000000..03ec30eb705e
--- /dev/null
+++ b/pkgs/applications/misc/gnome-commander/default.nix
@@ -0,0 +1,74 @@
+{ stdenv
+, fetchurl
+, substituteAll
+, gtk2
+, exiv2
+, libgsf
+, taglib
+, libunique
+, poppler
+, gnome2
+, gettext
+, gexiv2
+, glib
+, gnome3
+, itstool
+, libxml2
+, pkg-config
+, shared-mime-info
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-commander";
+  version = "1.10.3";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "7xMIUQWNYxlPeQv7uie2vitvKQbZI8zshHucxZUZOi4=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      schemadir = glib.makeSchemaPath "" "${pname}-${version}";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    glib # for glib-compile-schemas
+    itstool
+    libxml2 # for xmllint
+    shared-mime-info
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gtk2
+    exiv2
+    libgsf
+    taglib
+    libunique
+    poppler
+    gnome2.gnome_vfs
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    updateScript = gnome3.updateScript {
+      packageName = pname;
+    };
+  };
+
+  meta = with stdenv.lib; {
+    description = "Powerful file manager for the GNOME desktop environment";
+    homepage = https://gcmd.github.io/;
+    license = licenses.gpl2Plus;
+    maintainers = gnome3.maintainers;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/misc/gnome-commander/fix-paths.patch b/pkgs/applications/misc/gnome-commander/fix-paths.patch
new file mode 100644
index 000000000000..136179f45b67
--- /dev/null
+++ b/pkgs/applications/misc/gnome-commander/fix-paths.patch
@@ -0,0 +1,26 @@
+diff --git a/plugins/fileroller/file-roller-plugin.cc b/plugins/fileroller/file-roller-plugin.cc
+index b6623c19..da628917 100644
+--- a/plugins/fileroller/file-roller-plugin.cc
++++ b/plugins/fileroller/file-roller-plugin.cc
+@@ -91,7 +91,7 @@ static GSettingsSchemaSource* GetGlobalSchemaSource()
+     GSettingsSchemaSource   *global_schema_source;
+     std::string              g_schema_path(PREFIX);
+ 
+-    g_schema_path.append("/share/glib-2.0/schemas");
++    g_schema_path.append("@schemadir@");
+ 
+     global_schema_source = g_settings_schema_source_get_default ();
+ 
+diff --git a/src/gnome-cmd-data.cc b/src/gnome-cmd-data.cc
+index af73f583..95b23916 100644
+--- a/src/gnome-cmd-data.cc
++++ b/src/gnome-cmd-data.cc
+@@ -65,7 +65,7 @@ GSettingsSchemaSource* GnomeCmdData::GetGlobalSchemaSource()
+     GSettingsSchemaSource   *global_schema_source;
+     std::string              g_schema_path(PREFIX);
+ 
+-    g_schema_path.append("/share/glib-2.0/schemas");
++    g_schema_path.append("@schemadir@");
+ 
+     global_schema_source = g_settings_schema_source_get_default ();
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f75b3a41a2e6..20f90ab6609b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20206,6 +20206,8 @@ in
 
   celluloid = callPackage ../applications/video/celluloid { };
 
+  gnome-commander = callPackage ../applications/misc/gnome-commander { };
+
   gnome-recipes = callPackage ../applications/misc/gnome-recipes {
     inherit (gnome3) gnome-autoar;
   };
