From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cozy: rename directory and drop unused argument
Date: Sun, 29 Aug 2021 12:06:04 +0000
Message-ID: <136097.patch.c8624013d3cd@nixpkgs.nixlore.dev>
In-Reply-To: <136097@nixpkgs.nixlore.dev>
References: <136097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136097/commits/c8624013d3cd14134349f43f3272d97c32092ee9
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestions by @mweinelt and @r-rmcgibbo.
---
 .../audio/cozy-audiobooks/default.nix         | 93 -------------------
 pkgs/applications/audio/cozy/default.nix      | 92 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 93 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/audio/cozy-audiobooks/default.nix
 create mode 100644 pkgs/applications/audio/cozy/default.nix

diff --git a/pkgs/applications/audio/cozy-audiobooks/default.nix b/pkgs/applications/audio/cozy-audiobooks/default.nix
deleted file mode 100644
index fa864700dbe7..000000000000
--- a/pkgs/applications/audio/cozy-audiobooks/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{ lib, fetchFromGitHub
-, ninja
-, meson
-, pkg-config
-, wrapGAppsHook
-, appstream-glib
-, desktop-file-utils
-, gtk3
-, gst_all_1
-, gobject-introspection
-, libhandy
-, libdazzle
-, python3Packages
-, file
-, cairo
-, gettext
-, gnome
-, pantheon
-}:
-
-python3Packages.buildPythonApplication rec {
-
-  format = "other"; # no setup.py
-
-  pname = "cozy";
-  version = "1.1.2";
-
-  # Temporary fix
-  # See https://github.com/NixOS/nixpkgs/issues/57029
-  # and https://github.com/NixOS/nixpkgs/issues/56943
-  strictDeps = false;
-
-  src = fetchFromGitHub {
-    owner = "geigi";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-QENn8mFMk06/Uj8QJo0mJQ7frJNcv5RVNJwDB+H/LkI=";
-  };
-
-  nativeBuildInputs = [
-    meson ninja pkg-config
-    wrapGAppsHook
-    appstream-glib
-    desktop-file-utils
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk3
-    cairo
-    gettext
-    gnome.adwaita-icon-theme
-    libdazzle
-    libhandy
-    pantheon.granite
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-good
-    gst-plugins-ugly
-    gst-plugins-base
-    gst-plugins-bad
-  ]);
-
-  propagatedBuildInputs = with python3Packages; [
-    apsw
-    cairo
-    dbus-python
-    distro
-    gst-python
-    magic
-    mutagen
-    packaging
-    peewee
-    pygobject3
-    pytz
-    requests
-  ];
-
-  postPatch = ''
-    patchShebangs meson/*.py
-  '';
-
-  postInstall = ''
-    ln -s $out/bin/com.github.geigi.cozy $out/bin/cozy
-  '';
-
-  meta = with lib; {
-    description = "A modern audio book player for Linux using GTK 3";
-    homepage = "https://cozy.geigi.de/";
-    maintainers = [ maintainers.makefu ];
-    license = licenses.gpl3;
-  };
-}
diff --git a/pkgs/applications/audio/cozy/default.nix b/pkgs/applications/audio/cozy/default.nix
new file mode 100644
index 000000000000..afceca2a54ba
--- /dev/null
+++ b/pkgs/applications/audio/cozy/default.nix
@@ -0,0 +1,92 @@
+{ lib, fetchFromGitHub
+, ninja
+, meson
+, pkg-config
+, wrapGAppsHook
+, appstream-glib
+, desktop-file-utils
+, gtk3
+, gst_all_1
+, gobject-introspection
+, libhandy
+, libdazzle
+, python3Packages
+, cairo
+, gettext
+, gnome
+, pantheon
+}:
+
+python3Packages.buildPythonApplication rec {
+
+  format = "other"; # no setup.py
+
+  pname = "cozy";
+  version = "1.1.2";
+
+  # Temporary fix
+  # See https://github.com/NixOS/nixpkgs/issues/57029
+  # and https://github.com/NixOS/nixpkgs/issues/56943
+  strictDeps = false;
+
+  src = fetchFromGitHub {
+    owner = "geigi";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-QENn8mFMk06/Uj8QJo0mJQ7frJNcv5RVNJwDB+H/LkI=";
+  };
+
+  nativeBuildInputs = [
+    meson ninja pkg-config
+    wrapGAppsHook
+    appstream-glib
+    desktop-file-utils
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    cairo
+    gettext
+    gnome.adwaita-icon-theme
+    libdazzle
+    libhandy
+    pantheon.granite
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-good
+    gst-plugins-ugly
+    gst-plugins-base
+    gst-plugins-bad
+  ]);
+
+  propagatedBuildInputs = with python3Packages; [
+    apsw
+    cairo
+    dbus-python
+    distro
+    gst-python
+    magic
+    mutagen
+    packaging
+    peewee
+    pygobject3
+    pytz
+    requests
+  ];
+
+  postPatch = ''
+    patchShebangs meson/*.py
+  '';
+
+  postInstall = ''
+    ln -s $out/bin/com.github.geigi.cozy $out/bin/cozy
+  '';
+
+  meta = with lib; {
+    description = "A modern audio book player for Linux using GTK 3";
+    homepage = "https://cozy.geigi.de/";
+    maintainers = [ maintainers.makefu ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3597b93ea47d..de106c6efa8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1450,7 +1450,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) PCSC;
   };
 
-  cozy = callPackage ../applications/audio/cozy-audiobooks { };
+  cozy = callPackage ../applications/audio/cozy { };
 
   cpuid = callPackage ../os-specific/linux/cpuid { };
 
