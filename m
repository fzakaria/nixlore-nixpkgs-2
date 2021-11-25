From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] indicator-sound-switcher: init at 2.3.6
Date: Thu, 25 Nov 2021 20:45:37 +0000
Message-ID: <147413.patch.b416303513a5@nixpkgs.nixlore.dev>
In-Reply-To: <147413@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413/commits/b416303513a53b835a0aa53460dd8912d96bc628
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is added for a packaging request #136303
---
 .../indicator-sound-switcher/default.nix      | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/applications/audio/indicator-sound-switcher/default.nix

diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
new file mode 100644
index 000000000000..72d765c8fbc7
--- /dev/null
+++ b/pkgs/applications/audio/indicator-sound-switcher/default.nix
@@ -0,0 +1,65 @@
+{ python3Packages
+, lib
+, fetchurl
+, perlPackages
+, gettext
+, gtk3
+, gobject-introspection
+, intltool, wrapGAppsHook, glib
+, librsvg
+, libayatana-appindicator-gtk3
+, libpulseaudio
+, keybinder3
+, gdk-pixbuf
+}:
+
+let
+  name = "indicator-sound-switcher";
+  version = "2.3.6";
+in
+python3Packages.buildPythonApplication {
+#python3Packages.buildPythonPackage {
+  pname = name;
+  inherit version;
+  src = fetchurl {
+    url = "https://github.com/yktoo/${name}/archive/v${version}.tar.gz";
+    sha256 = "sha256:0xrywmppzrr4x6hhlsgrhbh516djzb04ms717vfbpycy7316arvr";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    intltool
+    wrapGAppsHook
+    glib
+    gdk-pixbuf
+  ];
+
+  buildInputs = [
+    librsvg
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.setuptools
+    python3Packages.pygobject3
+    gtk3
+    gobject-introspection
+    librsvg
+    libayatana-appindicator-gtk3
+    libpulseaudio
+    keybinder3
+  ];
+
+  makeWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib"
+  ];
+
+  meta = with lib; {
+    description = "Sound input/output selector indicator for Linux";
+    homepage = "https://yktoo.com/en/software/sound-switcher-indicator/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      alexnortung
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de0fe8f020fd..09beab1c195a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17064,6 +17064,8 @@ with pkgs;
   indicator-application-gtk2 = callPackage ../development/libraries/indicator-application/gtk2.nix { };
   indicator-application-gtk3 = callPackage ../development/libraries/indicator-application/gtk3.nix { };
 
+  indicator-sound-switcher = callPackage ../applications/audio/indicator-sound-switcher { };
+
   indilib = callPackage ../development/libraries/science/astronomy/indilib { };
   indi-full = callPackage ../development/libraries/science/astronomy/indilib/indi-full.nix { };
 
