From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curtail: init at 1.3.0
Date: Tue, 17 May 2022 13:26:28 +0000
Message-ID: <173397.patch.a99c57550b10@nixpkgs.nixlore.dev>
In-Reply-To: <173397@nixpkgs.nixlore.dev>
References: <173397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173397/commits/a99c57550b10765d151db5a273c7be415bbf3733
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/curtail/default.nix | 73 +++++++++++++++
 .../graphics/curtail/default.nix.orig         | 47 ++++++++++
 .../graphics/curtail/default.nix.rej          | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 213 insertions(+)
 create mode 100644 pkgs/applications/graphics/curtail/default.nix
 create mode 100644 pkgs/applications/graphics/curtail/default.nix.orig
 create mode 100644 pkgs/applications/graphics/curtail/default.nix.rej

diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
new file mode 100644
index 000000000000..0d23dc70d5fb
--- /dev/null
+++ b/pkgs/applications/graphics/curtail/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, fetchFromGitHub
+, meson
+, ninja
+, python3
+, gettext
+, gtk3
+, optipng
+, pngquant
+, jpegoptim
+, libwebp
+, glib
+, wrapGAppsHook
+, gobject-introspection
+, pango
+, appstream-glib
+, pkg-config
+, desktop-file-utils
+}:
+
+python3.pkgs.buildPythonApplication rec {
+
+  pname = "curtail";
+  version = "1.3.0";
+  src = fetchFromGitHub {
+    owner = "Huluti";
+    repo = "Curtail";
+    rev = version;
+    sha256 = "sha256-tNk+KI+DEMR63zfcBpfPTxAFKzvGWvpa9erK9SAAtPc=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    appstream-glib
+    desktop-file-utils
+    gettext
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    appstream-glib
+    gettext
+    glib
+    gobject-introspection
+    gtk3
+    jpegoptim
+    libwebp
+    optipng
+    pango
+    pngquant
+  ];
+
+  propagatedBuildInputs = [ python3.pkgs.pygobject3 ];
+
+  # This is needed to let gobject-introspection’s setup hook run
+  # Disabling this breaks icon themes (at least)
+  strictDeps = false;
+
+  # Tells the Python builder to use normal building methods instead of using a setup.py
+  format = "other";
+
+  preInstall = ''
+    patchShebangs --build /build/source/build-aux/meson/postinstall.py
+  '';
+
+  meta = with lib; {
+    description = "Simple & useful image compressor";
+    homepage = "https://github.com/Huluti/Curtail";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ anselschmueler ];
+  };
+}
diff --git a/pkgs/applications/graphics/curtail/default.nix.orig b/pkgs/applications/graphics/curtail/default.nix.orig
new file mode 100644
index 000000000000..babcedf2735b
--- /dev/null
+++ b/pkgs/applications/graphics/curtail/default.nix.orig
@@ -0,0 +1,47 @@
+{ fetchFromGitHub, meson, ninja, python3, gettext, gtk3, optipng, pngquant
+, jpegoptim, libwebp, glib, wrapGAppsHook, gobject-introspection, pango
+, appstream-glib, pkg-config, desktop-file-utils }:
+python3.pkgs.buildPythonApplication {
+  strictDeps = false;
+    # ^ This is needed to let gobject-introspection’s setup hook run
+    # Disabling this breaks icon themes (at least)
+  pname = "curtail";
+  version = "1.3.0";
+  src = fetchFromGitHub {
+    owner = "Huluti";
+    repo = "Curtail";
+    rev = "master";
+    sha256 = "sha256-DqCfhpiIsHbUwe7DsI2RSblV7Pc3PcZwsQiJUzXkQqg=";
+  };
+    # | The division between native and foreign inputs isn’t 100% clear to me
+    # Feel free to clean up, but this package cannot be cross-compiled anyways
+  nativeBuildInputs = [
+    wrapGAppsHook
+    appstream-glib
+    desktop-file-utils
+    gettext
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    appstream-glib
+    gettext
+    glib
+    gobject-introspection
+    gtk3
+    jpegoptim
+    libwebp
+    optipng
+    pango
+    pngquant
+  ];
+  propagatedBuildInputs = [ python3.pkgs.pygobject3 ];
+    # ^ Passes this to the Python wrapper
+    # Needed so the resulting Python script runs
+  format = "other";
+    # ^ Tells the Python builder to use normal building methods instead of using a setup.py
+  preInstall = ''
+    patchShebangs --build /build/source/build-aux/meson/postinstall.py
+  '';
+}
diff --git a/pkgs/applications/graphics/curtail/default.nix.rej b/pkgs/applications/graphics/curtail/default.nix.rej
new file mode 100644
index 000000000000..24892451c779
--- /dev/null
+++ b/pkgs/applications/graphics/curtail/default.nix.rej
@@ -0,0 +1,91 @@
+--- /dev/null
++++ /dev/null
+@@ -1,20 +1,38 @@
+-{ fetchFromGitHub, meson, ninja, python3, gettext, gtk3, optipng, pngquant
+-, jpegoptim, libwebp, glib, wrapGAppsHook, gobject-introspection, pango
+-, appstream-glib, pkg-config, desktop-file-utils }:
+-python3.pkgs.buildPythonApplication {
+-  strictDeps = false;
+-    # ^ This is needed to let gobject-introspection’s setup hook run
+-    # Disabling this breaks icon themes (at least)
++{ lib
++, fetchFromGitHub
++, meson
++, ninja
++, python3
++, gettext
++, gtk3
++, optipng
++, pngquant
++, jpegoptim
++, libwebp
++, glib
++, wrapGAppsHook
++, gobject-introspection
++, pango
++, appstream-glib
++, pkg-config
++, desktop-file-utils
++}:
++
++python3.pkgs.buildPythonApplication rec {
+   pname = "curtail";
+   version = "1.3.0";
++
+   src = fetchFromGitHub {
+     owner = "Huluti";
+     repo = "Curtail";
+-    rev = "master";
+-    sha256 = "sha256-DqCfhpiIsHbUwe7DsI2RSblV7Pc3PcZwsQiJUzXkQqg=";
++    rev = version;
++    sha256 = "sha256-tNk+KI+DEMR63zfcBpfPTxAFKzvGWvpa9erK9SAAtPc=";
+   };
+-    # | The division between native and foreign inputs isn’t 100% clear to me
+-    # Feel free to clean up, but this package cannot be cross-compiled anyways
++
++  # This is needed to let gobject-introspection’s setup hook run
++  # Disabling this breaks icon themes (at least)
++  strictDeps = false;
++
+   nativeBuildInputs = [
+     wrapGAppsHook
+     appstream-glib
+@@ -23,25 +41,32 @@ python3.pkgs.buildPythonApplication {
+     meson
+     ninja
+     pkg-config
++    gtk3
+   ];
++
+   buildInputs = [
+-    appstream-glib
+-    gettext
+     glib
+     gobject-introspection
+-    gtk3
+     jpegoptim
+     libwebp
+     optipng
+     pango
+     pngquant
+   ];
++
+   propagatedBuildInputs = [ python3.pkgs.pygobject3 ];
+-    # ^ Passes this to the Python wrapper
+-    # Needed so the resulting Python script runs
++
++  # Tells the Python builder to use normal building methods instead of using a setup.py
+   format = "other";
+-    # ^ Tells the Python builder to use normal building methods instead of using a setup.py
++
+   preInstall = ''
+     patchShebangs --build /build/source/build-aux/meson/postinstall.py
+   '';
++
++  meta = with lib; {
++    description = "Simple & useful image compressor";
++    homepage = "https://github.com/Huluti/Curtail";
++    license = licenses.gpl3Only;
++    maintainers = with maintainers; [ anselschmueler ];
++  };
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3eca9a02d604..55738f57e954 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35371,4 +35371,6 @@ with pkgs;
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
 
   mictray = callPackage ../tools/audio/mictray { };
+
+  curtail = callPackage ../applications/graphics/curtail { };
 }
