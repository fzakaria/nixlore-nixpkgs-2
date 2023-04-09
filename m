From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-system-monitor: init at 5.9.32
Date: Sun, 09 Apr 2023 06:17:59 +0000
Message-ID: <225377.patch.222cfb501b87@nixpkgs.nixlore.dev>
In-Reply-To: <225377@nixpkgs.nixlore.dev>
References: <225377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225377/commits/222cfb501b8731d5592a5dcc5f8b95290f53a222
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apps/deepin-system-monitor/default.nix    | 93 +++++++++++++++++++
 pkgs/desktops/deepin/default.nix              |  1 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix

diff --git a/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix b/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
new file mode 100644
index 000000000000..2a499b428898
--- /dev/null
+++ b/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
@@ -0,0 +1,93 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, qttools
+, deepin-gettext-tools
+, wrapQtAppsHook
+, dtkwidget
+, qt5integration
+, qt5platform-plugins
+, qtbase
+, qtsvg
+, qtx11extras
+, dde-qt-dbus-factory
+, dde-dock
+, gsettings-qt
+, procps
+, libpcap
+, libnl
+, util-linux
+, systemd
+, polkit
+}:
+
+stdenv.mkDerivation rec {
+  pname = "deepin-system-monitor";
+  version = "5.9.32";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-jze5Pigk4edjojmpNNwaVVfcpk5Aed/S0y9YE0HdC0A";
+  };
+
+  postPatch = ''
+    substituteInPlace deepin-system-monitor-main/process/process_controller.cpp \
+      deepin-system-monitor-main/process/priority_controller.cpp \
+      deepin-system-monitor-main/service/service_manager.cpp \
+      deepin-system-monitor-main/translations/policy/com.deepin.pkexec.deepin-system-monitor.policy \
+        --replace "/usr/bin/kill" "${util-linux}/bin/kill" \
+        --replace "/usr/bin/renice" "${util-linux}/bin/renice" \
+        --replace '/usr/bin/systemctl' '${lib.getBin systemd}/systemctl'
+
+    substituteInPlace deepin-system-monitor-main/{service/service_manager.cpp,process/{priority_controller.cpp,process_controller.cpp}} \
+      --replace "/usr/bin/pkexec" "${lib.getBin polkit}/bin/pkexec"
+
+    for file in $(grep -rl "/usr")
+    do
+      substituteInPlace $file \
+        --replace "/usr" "$out"
+    done
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qttools
+    deepin-gettext-tools
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    dtkwidget
+    qt5integration
+    qt5platform-plugins
+    qtbase
+    qtsvg
+    qtx11extras
+    dde-qt-dbus-factory
+    dde-dock
+    gsettings-qt
+    procps
+    libpcap
+    libnl
+  ];
+
+  cmakeFlags = [
+    "-DVERSION=${version}"
+    "-DUSE_DEEPIN_WAYLAND=OFF"
+  ];
+
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "A more user-friendly system monitor";
+    homepage = "https://github.com/linuxdeepin/deepin-system-monitor";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.deepin.members;
+  };
+}
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index fd9af904d15c..59f051a66215 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -49,6 +49,7 @@ let
     deepin-music = callPackage ./apps/deepin-music { };
     deepin-picker = callPackage ./apps/deepin-picker { };
     deepin-shortcut-viewer = callPackage ./apps/deepin-shortcut-viewer { };
+    deepin-system-monitor = callPackage ./apps/deepin-system-monitor { };
     deepin-terminal = callPackage ./apps/deepin-terminal { };
     deepin-reader = callPackage ./apps/deepin-reader { };
     deepin-voice-note = callPackage ./apps/deepin-voice-note { };
