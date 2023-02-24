From: "dyrnade" <gurescicem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paper-desktop-environment: init at 0.2.1
Date: Fri, 24 Feb 2023 23:17:41 +0000
Message-ID: <218112.patch.15bbf2aceedc@nixpkgs.nixlore.dev>
In-Reply-To: <218112@nixpkgs.nixlore.dev>
References: <218112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218112/commits/15bbf2aceedc18f6b18626fcd347189fab0fc250
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/default.nix |  2 +-
 .../services/x11/desktop-managers/paperde.nix | 61 ++++++++++++++++++
 nixos/release.nix                             |  5 ++
 .../desktops/paperde/applications/default.nix | 34 ++++++++++
 pkgs/desktops/paperde/default.nix             | 22 +++++++
 .../desktop/0001-fix-application-dirs.patch   | 42 ++++++++++++
 pkgs/desktops/paperde/desktop/default.nix     | 64 +++++++++++++++++++
 pkgs/desktops/paperde/ipc/default.nix         | 30 +++++++++
 pkgs/desktops/paperde/login1/default.nix      | 29 +++++++++
 .../paperde/status-notifier/default.nix       | 29 +++++++++
 pkgs/desktops/paperde/wayqt/default.nix       | 33 ++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 12 files changed, 356 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/x11/desktop-managers/paperde.nix
 create mode 100644 pkgs/desktops/paperde/applications/default.nix
 create mode 100644 pkgs/desktops/paperde/default.nix
 create mode 100644 pkgs/desktops/paperde/desktop/0001-fix-application-dirs.patch
 create mode 100644 pkgs/desktops/paperde/desktop/default.nix
 create mode 100644 pkgs/desktops/paperde/ipc/default.nix
 create mode 100644 pkgs/desktops/paperde/login1/default.nix
 create mode 100644 pkgs/desktops/paperde/status-notifier/default.nix
 create mode 100644 pkgs/desktops/paperde/wayqt/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 510561246a2b..c81a9b49cf19 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -20,7 +20,7 @@ in
   imports = [
     ./none.nix ./xterm.nix ./phosh.nix ./xfce.nix ./plasma5.nix ./lumina.nix
     ./lxqt.nix ./enlightenment.nix ./gnome.nix ./retroarch.nix ./kodi.nix
-    ./mate.nix ./pantheon.nix ./surf-display.nix ./cde.nix
+    ./mate.nix ./pantheon.nix ./surf-display.nix ./cde.nix ./paperde.nix
     ./cinnamon.nix
   ];
 
diff --git a/nixos/modules/services/x11/desktop-managers/paperde.nix b/nixos/modules/services/x11/desktop-managers/paperde.nix
new file mode 100644
index 000000000000..78c3bd122bc7
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/paperde.nix
@@ -0,0 +1,61 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  xcfg = config.services.xserver;
+  cfg = xcfg.desktopManager.paperde;
+
+in
+
+{
+  options = {
+
+    services.xserver.desktopManager.paperde.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc "Enable the Paperde desktop manager";
+    };
+
+    services.xserver.desktopManager.paperde.apps.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc "Install all CuboCore packages";
+    };
+
+  };
+
+
+  config = mkIf cfg.enable {
+
+    services.xserver.displayManager.sessionPackages = [
+      pkgs.paperde.paper-desktop
+    ];
+
+    environment.systemPackages =
+      pkgs.paperde.corePackages ++ [
+        pkgs.qt5ct
+        pkgs.breeze-icons
+        pkgs.wayfire
+        pkgs.xdg-desktop-portal # runtime
+        pkgs.xdg-desktop-portal-kde # runtime
+        pkgs.xdg-desktop-portal-gtk # runtime
+        pkgs.xdg-desktop-portal-wlr # runtime
+      ] ++ lib.optionals config.services.xserver.desktopManager.paperde.apps.enable (
+        builtins.attrValues (
+          builtins.removeAttrs (pkgs.CuboCore.packages pkgs.CuboCore) [ "libcsys" "libcprime" ]
+        )
+      );
+
+    environment.sessionVariables.WAYFIRE_CONFIG_FILE = "${pkgs.paperde.paper-desktop}/share/paperde/wayfire.ini";
+    environment.sessionVariables.QT_QPA_PLATFORM = "wayland";
+    qt.platformTheme = "qt5ct";
+
+    # Link some extra directories in /run/current-system/software/share
+    environment.pathsToLink = [
+      # FIXME: modules should link subdirs of `/share` rather than relying on this
+      "/share"
+    ];
+  };
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 78a74af41242..5bd41e7d08cf 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -382,6 +382,11 @@ in rec {
     ec2 = makeClosure ({ ... }:
       { imports = [ modules/virtualisation/amazon-image.nix ];
       });
+    paperde = makeClosure ({ ... }:
+      { services.xserver.enable = true;
+        services.xserver.displayManager.sddm.enable = true;
+        services.xserver.desktopManager.paperde.enable = true;
+      });
 
     kde = makeClosure ({ ... }:
       { services.xserver.enable = true;
diff --git a/pkgs/desktops/paperde/applications/default.nix b/pkgs/desktops/paperde/applications/default.nix
new file mode 100644
index 000000000000..d6e6cefa91fe
--- /dev/null
+++ b/pkgs/desktops/paperde/applications/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, ninja, qtx11extras, meson, ipc, fetchFromGitLab, pkgconfig, cmake, glib, wrapQtAppsHook, qtbase }:
+# autoreconfHook
+stdenv.mkDerivation rec {
+  pname = "applications";
+  version = "v0.1.1";
+  src = fetchFromGitLab {
+    hash = "sha256-P5KOqsOKnGXhGiU4solykGym69m8s5yFY5WBRE3ZIFw=";
+    domain = "gitlab.com";
+    owner = "desktop-frameworks";
+    repo = pname;
+    rev = version;
+  };
+  outputs = [ "out" ];
+  buildInputs = [
+    ninja
+    meson
+    pkgconfig
+    cmake
+    wrapQtAppsHook
+    ipc
+    glib
+    qtbase
+    qtx11extras
+  ];
+  mesonFlags = [ "--prefix=${placeholder "out"}/usr --buildtype=release" ];
+
+  meta = with lib; {
+    description = "This library provides a thin wrapper around QApplication, QGuiApplication and QCoreApplication, to provide
+single-instance functionality";
+    homepage = "https://gitlab.com/desktop-frameworks/applications";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/paperde/default.nix b/pkgs/desktops/paperde/default.nix
new file mode 100644
index 000000000000..44c5ad82321c
--- /dev/null
+++ b/pkgs/desktops/paperde/default.nix
@@ -0,0 +1,22 @@
+{ pkgs, makeScope, libsForQt5, qt5 }:
+let
+  packages = self: with self; {
+
+    login1 = callPackage ./login1 { };
+    ipc = callPackage ./ipc { };
+    status-notifier = callPackage ./status-notifier { };
+    wayqt = callPackage ./wayqt { };
+    applications = callPackage ./applications { inherit ipc; };
+    paper-desktop = callPackage ./desktop { inherit wayqt status-notifier ipc applications login1; };
+
+    corePackages = [
+      login1
+      ipc
+      status-notifier
+      wayqt
+      applications
+      paper-desktop
+    ];
+  };
+in
+makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/paperde/desktop/0001-fix-application-dirs.patch b/pkgs/desktops/paperde/desktop/0001-fix-application-dirs.patch
new file mode 100644
index 000000000000..d1d7fa922509
--- /dev/null
+++ b/pkgs/desktops/paperde/desktop/0001-fix-application-dirs.patch
@@ -0,0 +1,42 @@
+From 21e975381462c0f382797f5ef4cf93fbb042e277 Mon Sep 17 00:00:00 2001
+From: dyrnade <gurescicem@gmail.com>
+Date: Wed, 1 Feb 2023 22:52:37 +0100
+Subject: [PATCH] fix application dirs
+
+---
+ papershell/dock/tasks/tasks.cpp | 5 ++---
+ papershell/menu/papermenu.cpp   | 2 +-
+ 2 files changed, 3 insertions(+), 4 deletions(-)
+
+diff --git a/papershell/dock/tasks/tasks.cpp b/papershell/dock/tasks/tasks.cpp
+index dfb7c58..ee8b8b6 100644
+--- a/papershell/dock/tasks/tasks.cpp
++++ b/papershell/dock/tasks/tasks.cpp
+@@ -65,9 +65,8 @@ static inline QIcon getIconForAppId(QString mAppId)
+ 	}
+ 
+ 	QStringList appDirs = {
+-		QDir::home().filePath(".local/share/applications/"),
+-		"/usr/local/share/applications/",
+-		"/usr/share/applications/",
++		QDir::home().filePath(".nix-profile/share/applications/"),
++		"/run/current-system/sw/share/applications/",
+ 	};
+ 
+ 	QString iconName;
+diff --git a/papershell/menu/papermenu.cpp b/papershell/menu/papermenu.cpp
+index bd1ca1e..146b057 100644
+--- a/papershell/menu/papermenu.cpp
++++ b/papershell/menu/papermenu.cpp
+@@ -109,7 +109,7 @@ void papermenu::startSetup()
+ 
+ 	QFileSystemWatcher *watcher = new QFileSystemWatcher();
+ 
+-	watcher->addPath("/usr/share/applications/");
++	watcher->addPath("/run/current-system/sw/share/applications/");
+ 
+ 	connect(watcher, &QFileSystemWatcher::directoryChanged, this, &papermenu::setupAppsView);
+ 
+-- 
+2.39.0
+
diff --git a/pkgs/desktops/paperde/desktop/default.nix b/pkgs/desktops/paperde/desktop/default.nix
new file mode 100644
index 000000000000..417cb8c0e49b
--- /dev/null
+++ b/pkgs/desktops/paperde/desktop/default.nix
@@ -0,0 +1,64 @@
+{ stdenv, lib, qt5ct, xdg-user-dirs, xwayland, wayqt, ipc, login1, status-notifier, applications, CuboCore, ninja, meson, fetchFromGitLab, xdg-desktop-portal, xdg-desktop-portal-kde, xdg-desktop-portal-gtk, xdg-desktop-portal-wlr, wayland, wayland-protocols, wayfire, libsForQt5, pkg-config, cmake, glib, wrapQtAppsHook, qtbase }:
+
+stdenv.mkDerivation rec {
+  pname = "paper/paperde";
+  version = "v0.2.1";
+  src = fetchFromGitLab {
+    hash = "sha256-eYbFcmVfXithJjmMVNN7nX+9DBYhpiaBv27JAMiPua8=";
+    domain = "gitlab.com";
+    owner = "cubocore";
+    repo = pname;
+    rev = version;
+  };
+  outputs = [ "out" ];
+  buildInputs = [
+    wayland
+    wayqt
+    login1
+    status-notifier
+    ipc
+    applications
+    ninja
+    meson
+    pkg-config
+    cmake
+    CuboCore.libcprime
+    CuboCore.libcsys
+    wayfire
+    libsForQt5.qt5.qtbase
+    libsForQt5.qt5.qtsvg
+    libsForQt5.qt5.qttools
+    libsForQt5.libdbusmenu
+    wayland
+    wayland-protocols
+    xwayland
+    wrapQtAppsHook
+  ];
+  passthru.providedSessions = [ "paperdesktop" ];
+  mesonFlags = [ "--prefix=${placeholder "out"} --buildtype=release" ];
+
+  patches = [
+    ./0001-fix-application-dirs.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace ./sessionmanager/paperdesktop.desktop --replace /usr/bin $out/bin
+    substituteInPlace ./papershell/shell/papershell.conf --replace /usr/share/ $out/share
+    substituteInPlace ./papershell/shell/papershell.conf --replace /usr/lib/coreapps/plugins $out/lib/paperde/plugins
+    substituteInPlace ./sessionmanager/wayfire.ini.in --replace /usr/libexec/xdg-desktop-portal ${xdg-desktop-portal}/libexec/xdg-desktop-portal
+    substituteInPlace ./sessionmanager/wayfire.ini.in --replace /usr/libexec/xdg-desktop-portal-wlr ${xdg-desktop-portal-wlr}/libexec/xdg-desktop-portal-wlr
+    substituteInPlace ./settings/org.cubocore.PaperSettings.desktop --replace Exec=papersettings Exec=${placeholder "out"}/bin/papersettings
+    mkdir -p $out/lib/paperde/plugins
+    for p in "${CuboCore.coreaction}/lib/coreapps/plugins/*" "${CuboCore.coretoppings}/lib/coreapps/plugins/*";
+    do
+      ln -sf $p $out/lib/paperde/plugins/$(basename $p)
+    done
+  '';
+
+  meta = with lib; {
+    description = "An awesome Desktop Environment built on top of Qt/Wayland and wayfire";
+    homepage = "https://gitlab.com/cubocore/paper/paperde";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/paperde/ipc/default.nix b/pkgs/desktops/paperde/ipc/default.nix
new file mode 100644
index 000000000000..b49d1054afd2
--- /dev/null
+++ b/pkgs/desktops/paperde/ipc/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, ninja, meson, fetchFromGitLab, pkgconfig, cmake, wrapQtAppsHook, qtbase }:
+stdenv.mkDerivation rec {
+  pname = "ipc";
+  version = "v0.1.1";
+  src = fetchFromGitLab {
+    hash = "sha256-7tjO7s14YdvgiApgJr5SpmLVA3jz644nuVRNiJQi9k4=";
+    domain = "gitlab.com";
+    owner = "desktop-frameworks";
+    repo = pname;
+    rev = version;
+  };
+  outputs = [ "out" ];
+  buildInputs = [
+    ninja
+    meson
+    pkgconfig
+    cmake
+    wrapQtAppsHook
+    qtbase
+  ];
+
+  mesonFlags = [ "--prefix=${placeholder "out"}/usr --buildtype=release" ];
+
+  meta = with lib; {
+    description = "A very simple set of IPC classes for inter-process communication";
+    homepage = "https://gitlab.com/desktop-frameworks/ipc";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/paperde/login1/default.nix b/pkgs/desktops/paperde/login1/default.nix
new file mode 100644
index 000000000000..afaa9380badf
--- /dev/null
+++ b/pkgs/desktops/paperde/login1/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, ninja, meson, fetchFromGitLab, pkgconfig, cmake, wrapQtAppsHook, qtbase }:
+stdenv.mkDerivation rec {
+  pname = "login1";
+  version = "v0.1.1";
+  src = fetchFromGitLab {
+    hash = "sha256-iPujkSKXHXd60EG7L+s87/ejTotPbRHKXwrLdFDzzpU=";
+    domain = "gitlab.com";
+    owner = "desktop-frameworks";
+    repo = pname;
+    rev = version;
+  };
+  outputs = [ "out" ];
+  buildInputs = [
+    ninja
+    meson
+    pkgconfig
+    cmake
+    wrapQtAppsHook
+    qtbase
+  ];
+  mesonFlags = [ "--prefix=${placeholder "out"}/usr --buildtype=release" ];
+
+  meta = with lib; {
+    description = "Implementation of systemd/elogind for DFL";
+    homepage = "https://gitlab.com/desktop-frameworks/login1";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/paperde/status-notifier/default.nix b/pkgs/desktops/paperde/status-notifier/default.nix
new file mode 100644
index 000000000000..ee1ad305b572
--- /dev/null
+++ b/pkgs/desktops/paperde/status-notifier/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, ninja, meson, fetchFromGitLab, pkgconfig, cmake, wrapQtAppsHook, qtbase }:
+stdenv.mkDerivation rec {
+  pname = "status-notifier";
+  version = "v0.1.1";
+  src = fetchFromGitLab {
+    hash = "sha256-xNq7elaj+deDPKlm8BSDdP0PpCtn9WC919AK7Hvh10g=";
+    domain = "gitlab.com";
+    owner = "desktop-frameworks";
+    repo = pname;
+    rev = version;
+  };
+  outputs = [ "out" ];
+  buildInputs = [
+    ninja
+    meson
+    pkgconfig
+    cmake
+    wrapQtAppsHook
+    qtbase
+  ];
+  mesonFlags = [ "--prefix=${placeholder "out"}/usr --buildtype=release" ];
+
+  meta = with lib; {
+    description = "Implementation of the XDG Status Notification Specifications. DFL::StatusNotifierWatcher and DFL::StatusNotifierItem classes make it easy to create a system tray applications";
+    homepage = "https://gitlab.com/desktop-frameworks/status-notifier";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/paperde/wayqt/default.nix b/pkgs/desktops/paperde/wayqt/default.nix
new file mode 100644
index 000000000000..eb5601eccc36
--- /dev/null
+++ b/pkgs/desktops/paperde/wayqt/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, ninja, qtx11extras, meson, fetchFromGitLab, wayland, wayland-protocols, pkgconfig, cmake, wrapQtAppsHook, qtbase }:
+stdenv.mkDerivation rec {
+  pname = "wayqt";
+  version = "v0.1.1";
+  src = fetchFromGitLab {
+    hash = "sha256-PL8XMddOtHsxgT6maDXMDvbHp2oW8CsMeKVtIAlmq7w=";
+    domain = "gitlab.com";
+    owner = "desktop-frameworks";
+    repo = pname;
+    rev = version;
+  };
+  outputs = [ "out" ];
+
+  buildInputs = [
+    ninja
+    meson
+    pkgconfig
+    cmake
+    wayland
+    wayland-protocols
+    qtbase
+    wrapQtAppsHook
+    qtx11extras
+  ];
+  mesonFlags = [ "--prefix=${placeholder "out"}/usr --buildtype=release" ];
+
+  meta = with lib; {
+    description = "A Qt-based wrapper for various wayland protocols";
+    homepage = "https://gitlab.com/desktop-frameworks/wayqt";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ebc8418f09b2..4e3b97b7766b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36177,6 +36177,12 @@ with pkgs;
     inherit qt5 libsForQt5;
   });
 
+  paperde = recurseIntoAttrs (import ../desktops/paperde {
+    inherit pkgs;
+    inherit (lib) makeScope;
+    inherit qt5 libsForQt5;
+  });
+
   mate = recurseIntoAttrs (callPackage ../desktops/mate { });
 
   pantheon = recurseIntoAttrs (callPackage ../desktops/pantheon { });
