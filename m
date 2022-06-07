From: "MatthiasBenaets" <matthias.benaets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oversteer: init a 0.7.1
Date: Tue, 07 Jun 2022 18:38:38 +0000
Message-ID: <176779.patch.72c401bbc36e@nixpkgs.nixlore.dev>
In-Reply-To: <176779@nixpkgs.nixlore.dev>
References: <176779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176779/commits/72c401bbc36edf7783de1321646edf3fe75fa855
X-GitHub-Login: MatthiasBenaets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/oversteer/default.nix | 58 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/tools/games/oversteer/default.nix

diff --git a/pkgs/tools/games/oversteer/default.nix b/pkgs/tools/games/oversteer/default.nix
new file mode 100644
index 000000000000..fec73cb7b781
--- /dev/null
+++ b/pkgs/tools/games/oversteer/default.nix
@@ -0,0 +1,58 @@
+{ lib, stdenv, meson, ninja, pkgconfig, gettext, cmake, udev, fetchFromGitHub, python3
+, wrapGAppsHook, gtk3, glib, gnome3, appstream-glib, gobject-introspection, desktop-file-utils }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "oversteer";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "berarma";
+    repo = pname;
+    rev = version;
+    sha256 = "zugyB8QvnMdqXJf41oiR/beDLbK//FIPF5AcESSmKPc=";
+  };
+
+  format = "other";
+
+  strictDeps = false;
+
+  postPatch = ''
+    mkdir -p $out/lib/udev/rules.d
+
+    substituteInPlace meson.build \
+      --replace "py_installation.get_path('purelib')" "'$out/'" \
+      --replace "pkgdatadir + '/udev'" "'$out/lib/udev/rules.d'" \
+      --replace "get_option('udev_rules_dir')" "'$out/lib/udev/rules.d'"
+    substituteInPlace data/meson.build \
+      --replace "udev_rules_dir" "'$out/lib/udev/rules.d'"
+    sed -i '21,31d' meson.build
+
+    chmod +x scripts/meson_post_install.py
+    patchShebangs scripts/meson_post_install.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    pkgconfig
+    wrapGAppsHook
+    desktop-file-utils
+    appstream-glib
+    gobject-introspection
+    cmake
+    udev
+  ];
+
+  buildInputs = [ udev gtk3 glib gnome3.adwaita-icon-theme python3 ];
+
+  propagatedBuildInputs = with python3.pkgs; [ pyudev pyxdg evdev pygobject3 matplotlib scipy ];
+
+  meta = with lib; {
+    description = "Application to configure Logitech steering wheels on Linux";
+    homepage = "https://github.com/berarma/oversteer";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ matthiasbenaets ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd67e6d3a16c..1188a2e7cfcd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1176,6 +1176,8 @@ with pkgs;
 
   nominatim = callPackage ../servers/nominatim { };
 
+  oversteer = callPackage ../tools/games/oversteer { };
+
   pferd = callPackage ../tools/misc/pferd {};
 
   qFlipper = libsForQt515.callPackage ../tools/misc/qflipper { };
