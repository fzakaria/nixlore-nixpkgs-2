From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] curtail: init at 1.3.0
Date: Tue, 17 May 2022 13:06:28 +0000
Message-ID: <173395.patch.a7cb40fde063@nixpkgs.nixlore.dev>
In-Reply-To: <173395@nixpkgs.nixlore.dev>
References: <173395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173395/commits/a7cb40fde063636b72af60e91a11a22af8a306da
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/curtail/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/graphics/curtail/default.nix

diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
new file mode 100644
index 000000000000..a573980c1bb2
--- /dev/null
+++ b/pkgs/applications/graphics/curtail/default.nix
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
+    # | The division between native and foreign inputs isn’t clear to me
+    # If you want to cross-build this package for some reason, feel free to edit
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
