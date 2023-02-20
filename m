From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.mate-dock-applet: init at 21.10.0-unstable-2022-10-05
Date: Mon, 20 Feb 2023 15:46:18 +0000
Message-ID: <217325.patch.c4cc3ec983f4@nixpkgs.nixlore.dev>
In-Reply-To: <217325@nixpkgs.nixlore.dev>
References: <217325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217325/commits/c4cc3ec983f4478b677456295902178b4dfb9608
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/default.nix                |  1 +
 .../mate/mate-dock-applet/default.nix         | 75 +++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/desktops/mate/mate-dock-applet/default.nix

diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index da8c8e065789..5ee20cbb4345 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -27,6 +27,7 @@ let
     mate-common = callPackage ./mate-common { };
     mate-control-center = callPackage ./mate-control-center { };
     mate-desktop = callPackage ./mate-desktop { };
+    mate-dock-applet = callPackage ./mate-dock-applet { };
     mate-gsettings-overrides = callPackage ./mate-gsettings-overrides { };
     mate-icon-theme = callPackage ./mate-icon-theme { };
     mate-icon-theme-faenza = callPackage ./mate-icon-theme-faenza { };
diff --git a/pkgs/desktops/mate/mate-dock-applet/default.nix b/pkgs/desktops/mate/mate-dock-applet/default.nix
new file mode 100644
index 000000000000..fb5470285686
--- /dev/null
+++ b/pkgs/desktops/mate/mate-dock-applet/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, fetchFromGitHub
+, autoreconfHook
+, bamf
+, gobject-introspection
+, libnotify
+, libwnck
+, mate-panel
+, pkg-config
+, python3Packages
+, wrapGAppsHook
+, gitUpdater
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mate-dock-applet";
+  version = "21.10.0-unstable-2022-10-05";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "ubuntu-mate";
+    repo = pname;
+    rev = "1d2c89daa8feb55d77dc200e7872b0312e635ad3";
+    hash = "sha256-R0JjN3xc+35Cba7G7Q3ZnpC3nxW+3Vg4EORfgu49mo0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gobject-introspection
+    pkg-config
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    bamf
+    libnotify
+    libwnck
+    mate-panel
+  ];
+
+  pythonPath = with python3Packages; [
+    dbus-python
+    distro
+    pillow
+    pycairo
+    pygobject3
+    pyxdg
+    xlib
+  ];
+
+  postPatch = ''
+    substituteInPlace src/org.mate.panel.applet.DockAppletFactory.service.in \
+      --replace-fail "/usr/bin/env python3 " ""
+  '';
+
+  configureFlags = [
+    "--with-gtk3"
+  ];
+
+  postFixup = ''
+    wrapGApp $out/lib/mate-applets/${pname}/dock_applet.py \
+      --set PYTHONPATH "$PYTHONPATH"
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Application dock for the MATE panel";
+    homepage = "https://github.com/ubuntu-mate/mate-dock-applet";
+    changelog = "https://github.com/ubuntu-mate/mate-dock-applet/releases/tag/${version}";
+    license = [ lib.licenses.gpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.mate.members;
+  };
+}
