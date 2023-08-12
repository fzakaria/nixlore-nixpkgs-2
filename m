From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gupnp: switch default version from 1.4.z to 1.6.z
Date: Sat, 12 Aug 2023 02:44:16 +0000
Message-ID: <248622.patch.bbcd089a930d@nixpkgs.nixlore.dev>
In-Reply-To: <248622@nixpkgs.nixlore.dev>
References: <248622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248622/commits/bbcd089a930dfa9f0f8797b474a400b9a5ecf4a2
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gupnp/1.4.nix     | 93 ++++++++++++++++++++
 pkgs/development/libraries/gupnp/default.nix | 93 --------------------
 pkgs/top-level/all-packages.nix              |  4 +-
 3 files changed, 95 insertions(+), 95 deletions(-)
 create mode 100644 pkgs/development/libraries/gupnp/1.4.nix
 delete mode 100644 pkgs/development/libraries/gupnp/default.nix

diff --git a/pkgs/development/libraries/gupnp/1.4.nix b/pkgs/development/libraries/gupnp/1.4.nix
new file mode 100644
index 000000000000..4bff529a5156
--- /dev/null
+++ b/pkgs/development/libraries/gupnp/1.4.nix
@@ -0,0 +1,93 @@
+{ stdenv
+, lib
+, fetchurl
+, fetchpatch2
+, meson
+, ninja
+, pkg-config
+, gobject-introspection
+, vala
+, gtk-doc
+, docbook_xsl
+, docbook_xml_dtd_412
+, docbook_xml_dtd_45
+, glib
+, gssdp
+, libsoup
+, libxml2
+, libuuid
+, gnome
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gupnp";
+  version = "1.4.4";
+
+  outputs = [ "out" "dev" ]
+    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gupnp/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-N2GxXLBjYh+Efz7/t9djfwMXUA/Ka9oeGQT3OSF1Ch8=";
+  };
+
+  patches = [
+    # Bring .pc file in line with our patched pkg-config.
+    ./0001-pkg-config-Declare-header-dependencies-as-public.patch
+
+    # Fix build against libxml2 2.11
+    # https://gitlab.gnome.org/GNOME/gupnp/-/merge_requests/34
+    (fetchpatch2 {
+      url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/bc56f02b0f89e96f2bd74af811903d9931965f58.patch";
+      hash = "sha256-KCHlq7Es+WLIWKgIgGVTaHarVQIiZPEi5r6nMAhXTgY=";
+    })
+  ];
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    vala
+    gtk-doc
+    docbook_xsl
+    docbook_xml_dtd_412
+    docbook_xml_dtd_45
+  ];
+
+  buildInputs = [
+    libuuid
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gssdp
+    libsoup
+    libxml2
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
+  ];
+
+  # Bail out! ERROR:../tests/test-bugs.c:168:test_on_timeout: code should not be reached
+  doCheck = !stdenv.isDarwin;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = pname;
+      freeze = true;
+    };
+  };
+
+  meta = with lib; {
+    homepage = "http://www.gupnp.org/";
+    description = "An implementation of the UPnP specification";
+    license = licenses.lgpl2Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
deleted file mode 100644
index 4bff529a5156..000000000000
--- a/pkgs/development/libraries/gupnp/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, fetchpatch2
-, meson
-, ninja
-, pkg-config
-, gobject-introspection
-, vala
-, gtk-doc
-, docbook_xsl
-, docbook_xml_dtd_412
-, docbook_xml_dtd_45
-, glib
-, gssdp
-, libsoup
-, libxml2
-, libuuid
-, gnome
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gupnp";
-  version = "1.4.4";
-
-  outputs = [ "out" "dev" ]
-    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gupnp/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-N2GxXLBjYh+Efz7/t9djfwMXUA/Ka9oeGQT3OSF1Ch8=";
-  };
-
-  patches = [
-    # Bring .pc file in line with our patched pkg-config.
-    ./0001-pkg-config-Declare-header-dependencies-as-public.patch
-
-    # Fix build against libxml2 2.11
-    # https://gitlab.gnome.org/GNOME/gupnp/-/merge_requests/34
-    (fetchpatch2 {
-      url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/bc56f02b0f89e96f2bd74af811903d9931965f58.patch";
-      hash = "sha256-KCHlq7Es+WLIWKgIgGVTaHarVQIiZPEi5r6nMAhXTgY=";
-    })
-  ];
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-    vala
-    gtk-doc
-    docbook_xsl
-    docbook_xml_dtd_412
-    docbook_xml_dtd_45
-  ];
-
-  buildInputs = [
-    libuuid
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    gssdp
-    libsoup
-    libxml2
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
-  ];
-
-  # Bail out! ERROR:../tests/test-bugs.c:168:test_on_timeout: code should not be reached
-  doCheck = !stdenv.isDarwin;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      freeze = true;
-    };
-  };
-
-  meta = with lib; {
-    homepage = "http://www.gupnp.org/";
-    description = "An implementation of the UPnP specification";
-    license = licenses.lgpl2Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17cf988d94a1..0ec23104ecd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8797,9 +8797,9 @@ with pkgs;
 
   gup = callPackage ../development/tools/build-managers/gup { };
 
-  gupnp = callPackage ../development/libraries/gupnp { };
-
+  gupnp_1_4 = callPackage ../development/libraries/gupnp/1.4.nix { };
   gupnp_1_6 = callPackage ../development/libraries/gupnp/1.6.nix { };
+  gupnp = gupnp_1_6;
 
   gupnp-av = callPackage ../development/libraries/gupnp-av { };
 
