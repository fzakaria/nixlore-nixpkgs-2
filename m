From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] lomiri.system-settings: init at unstable 2020-12-08
Date: Mon, 04 Jan 2021 02:49:35 +0000
Message-ID: <108366.patch.ffcdd69c47a3@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/ffcdd69c47a3e7723b8fb4d8ee5ed2dc70501fad
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  5 ++-
 .../0001-Make_apt-pkg_optional_in_tests.patch | 31 +++++++++++++
 .../lomiri/system-settings/default.nix        | 45 +++++++++++++++++++
 3 files changed, 79 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/desktops/lomiri/system-settings/0001-Make_apt-pkg_optional_in_tests.patch
 create mode 100644 pkgs/desktops/lomiri/system-settings/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index ac72d088b73e..6f15692bd22f 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -7,13 +7,14 @@ let
     libqtdbustest = callPackage ./libqtdbustest { };
     unity-api = callPackage ./unity-api { };
     geonames = callPackage ./geonames { };
-    dbus-test-runner = callPackage ./dbus-test-runner{ };
+    dbus-test-runner = callPackage ./dbus-test-runner { };
     qmenumodel = callPackage ./qmenumodel { };
     ubuntu-app-launch = callPackage ./ubuntu-app-launch { };
     ubuntu-ui-toolkit = callPackage ./ubuntu-ui-toolkit { };
     libqtdbusmock = callPackage ./libqtdbusmock { };
     click = callPackage ./click { };
     dbus-cpp = callPackage ./dbus-cpp { };
-    trust-store = callPackage ./trust-store{ };
+    trust-store = callPackage ./trust-store { };
+    system-settings = callPackage ./system-settings { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/system-settings/0001-Make_apt-pkg_optional_in_tests.patch b/pkgs/desktops/lomiri/system-settings/0001-Make_apt-pkg_optional_in_tests.patch
new file mode 100644
index 000000000000..4c00a0cd325a
--- /dev/null
+++ b/pkgs/desktops/lomiri/system-settings/0001-Make_apt-pkg_optional_in_tests.patch
@@ -0,0 +1,31 @@
+From 508bd9a07a52b7397d890a32bcb1da39ad59188f Mon Sep 17 00:00:00 2001
+From: OPNA2608 <christoph.neidahl@gmail.com>
+Date: Sun, 3 Jan 2021 22:51:07 +0100
+Subject: [PATCH] Make apt-pkg optional in tests
+
+---
+ tests/mocks/Ubuntu/SystemSettings/Update/CMakeLists.txt | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/tests/mocks/Ubuntu/SystemSettings/Update/CMakeLists.txt b/tests/mocks/Ubuntu/SystemSettings/Update/CMakeLists.txt
+index 373dfaf4..1e5f076f 100644
+--- a/tests/mocks/Ubuntu/SystemSettings/Update/CMakeLists.txt
++++ b/tests/mocks/Ubuntu/SystemSettings/Update/CMakeLists.txt
+@@ -6,9 +6,13 @@ include_directories(
+     /usr/include/apt-pkg/
+ )
+ 
++if (DEB_SYSTEM)
++  set(apt-pkg apt-pkg)
++endif(DEP_SYSTEM)
++
+ set(PLUGIN_LIBS
+     UpdatePlugin
+-    apt-pkg
++    ${apt-pkg}
+ )
+ 
+ set(MOCK_SYSTEMUPDATE_SRCS
+-- 
+2.29.2
+
diff --git a/pkgs/desktops/lomiri/system-settings/default.nix b/pkgs/desktops/lomiri/system-settings/default.nix
new file mode 100644
index 000000000000..ea0ee3e2b96c
--- /dev/null
+++ b/pkgs/desktops/lomiri/system-settings/default.nix
@@ -0,0 +1,45 @@
+{ mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config, intltool, qtbase, qtdeclarative, upower, accountsservice_0642, geonames, click, gsettings-qt, gtk3, gnome3, trust-store, libqtdbusmock, libqtdbustest, xvfb_run, polkit
+}:
+
+mkDerivation rec {
+  pname = "system-settings-unstable";
+  version = "2020-12-08";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "system-settings";
+    rev = "3d579015d321a880810d73755c823e28ff2fdfed";
+    sha256 = "0r6y4jzwqbahv6s152zb6h13xdg7bpv908x0icrbag2rv1g14m1b";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "system-settings_Make_apt-pkg_optional.patch";
+      url = "https://gitlab.manjaro.org/manjaro-arm/packages/community/lomiri-dev/system-settings-git/-/raw/729c48e5ddbb6e47a5259fc3ec7af11ff154aa83/no-deb-system-updates.patch";
+      sha256 = "1sjrvr14dzp1f7nhmv74gm6vjc6ky194qradyhwsf0adv21fg0wl";
+    })
+    ./0001-Make_apt-pkg_optional_in_tests.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace '$''\{CMAKE_INSTALL_PREFIX}/$''\{LIBDIR}' '$''\{LIBDIR}'
+  '';
+
+  nativeBuildInputs = [ cmake pkg-config intltool ];
+
+  buildInputs = [ qtbase qtdeclarative upower accountsservice_0642 geonames click gsettings-qt gtk3 gnome3.gnome-desktop.dev trust-store libqtdbusmock libqtdbustest xvfb_run polkit ];
+
+  meta = with lib; {
+    description = "System Settings application for Ubuntu Touch";
+    longDescription = ''
+      This package contains the System Settings application used on the
+      Ubuntu Touch images, it's designed for phones, tablets and convergent
+      devices.
+    '';
+    homepage = "https://launchpad.net/ubuntu-system-settings";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
