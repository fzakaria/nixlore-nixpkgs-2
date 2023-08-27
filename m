From: "Nadim Kobeissi" <nadim@symbolic.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mcontrolcenter: init at 0.4.1
Date: Sun, 27 Aug 2023 17:20:19 +0000
Message-ID: <251816.patch.cf9c4a734405@nixpkgs.nixlore.dev>
In-Reply-To: <251816@nixpkgs.nixlore.dev>
References: <251816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251816/commits/cf9c4a7344052f9e0b9b708ad81527d5ddec075a
X-GitHub-Login: nadimkobeissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MControlCenter provides a relatively full-featured control panel
for MSI laptops, written in Qt. It allows users to control MSI
laptop power plans, fan speed, battery charging limits, keyboard
backlight settings, USB power sharing and more.

The application comes with strong desktop integration: shortcuts,
taskbar item, etc. etc. -- screenshots here:
https://github.com/dmitry-s93/MControlCenter/blob/main/README.md

This package has been previous requested by the NixOS community:
https://github.com/NixOS/nixpkgs/issues/244881

The package comes with a patch that corrects MControlCenter's path
to the `modprobe` binary, allowing it to automatically load the
`ec_sys` kernel module (included with NixOS by default) with
the right settings when launched.

This NixOS package has been fully tested on a NixOS Plasma5 desktop.
---
 .../linux/mcontrolcenter/default.nix          |  2 +
 .../linux/mcontrolcenter/derivation.nix       | 64 +++++++++++++++++++
 .../linux/mcontrolcenter/modprobe.patch       | 13 ++++
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/os-specific/linux/mcontrolcenter/default.nix
 create mode 100644 pkgs/os-specific/linux/mcontrolcenter/derivation.nix
 create mode 100644 pkgs/os-specific/linux/mcontrolcenter/modprobe.patch

diff --git a/pkgs/os-specific/linux/mcontrolcenter/default.nix b/pkgs/os-specific/linux/mcontrolcenter/default.nix
new file mode 100644
index 0000000000000..105e11611daa3
--- /dev/null
+++ b/pkgs/os-specific/linux/mcontrolcenter/default.nix
@@ -0,0 +1,2 @@
+{ pkgs ? import <nixpkgs> {} }:
+pkgs.libsForQt5.callPackage ./derivation.nix {}
diff --git a/pkgs/os-specific/linux/mcontrolcenter/derivation.nix b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
new file mode 100644
index 0000000000000..e0cc4c22db436
--- /dev/null
+++ b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
@@ -0,0 +1,64 @@
+{ pkgs, lib, stdenv, qtbase, wrapQtAppsHook, qttools, makeDesktopItem, copyDesktopItems, fetchFromGitHub }:
+
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "mcontrolcenter";
+  version = "0.4.1";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "MControlCenter";
+      exec = "mcontrolcenter";
+      icon = "mcontrolcenter";
+      comment = finalAttrs.meta.description;
+      desktopName = "MControlCenter";
+      categories = [ "System" ];
+    })
+  ];
+
+  buildInputs = [
+    pkgs.cmake
+    qtbase
+  ];
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    qttools
+    copyDesktopItems
+  ];
+
+  src = fetchFromGitHub {
+    owner = "dmitry-s93";
+    repo = "MControlCenter";
+    rev = "f04ca9878f0ccfa5ea849a3bd17bcb79a5f52a0a";
+    hash = "sha256-SV78OVRGzy2zFLT3xqeUtbjlh81Z97PVao18P3h/8dI=";
+  };
+
+  patches = [ ./modprobe.patch ];
+
+  cmakeFlags = [
+    "-DENABLE_TESTING=OFF"
+    "-DENABLE_INSTALL=ON"
+  ];
+
+  installPhase = ''
+    	install -Dm755 mcontrolcenter $out/bin/mcontrolcenter
+    	install -Dm755 helper/mcontrolcenter-helper $out/libexec/mcontrolcenter-helper
+    	install -Dm644  $src/resources/mcontrolcenter.svg $out/share/icons/hicolor/32x32/apps/mcontrolcenter.svg
+    	install -Dm644 $src/src/helper/mcontrolcenter-helper.conf $out/share/dbus-1/system.d/mcontrolcenter-helper.conf
+      mkdir -p $out/share/dbus-1/system-services
+      echo "[D-BUS Service]" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
+      echo "Name=mcontrolcenter.helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
+      echo "Exec=$out/libexec/mcontrolcenter-helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
+      echo "User=root" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/dmitry-s93/MControlCenter";
+    description = ''
+      An application that allows you to change the settings of MSI laptops running Linux.";
+    '';
+    licencse = licenses.gpl3;
+    platforms = with platforms; linux;
+    # maintainers = [ maintainers.nadimkobeissi ];
+  };
+})
diff --git a/pkgs/os-specific/linux/mcontrolcenter/modprobe.patch b/pkgs/os-specific/linux/mcontrolcenter/modprobe.patch
new file mode 100644
index 0000000000000..d444445699f3e
--- /dev/null
+++ b/pkgs/os-specific/linux/mcontrolcenter/modprobe.patch
@@ -0,0 +1,13 @@
+diff --git a/src/helper/helper.cpp b/src/helper/helper.cpp
+index 5c291c8..382c18f 100644
+--- a/src/helper/helper.cpp
++++ b/src/helper/helper.cpp
+@@ -57,7 +57,7 @@ bool Helper::isEcSysModuleLoaded() const {
+ bool Helper::loadEcSysModule() const {
+     fprintf(stderr, "%s\n", qPrintable("Trying to load the ec_sys kernel module"));
+     auto *process = new QProcess();
+-    process->start("sh", QStringList() << "-c" << "/usr/sbin/modprobe ec_sys write_support=1 2>&1");
++    process->start("sh", QStringList() << "-c" << "/run/current-system/sw/bin/modprobe ec_sys write_support=1 2>&1");
+     process->waitForFinished(1000);
+     if (QByteArray output = process->readAllStandardOutput(); output != "")
+         fprintf(stderr, "%s", qPrintable(output));
