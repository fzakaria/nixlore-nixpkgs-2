From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uresourced: init at 0.3.0
Date: Sun, 21 Feb 2021 15:01:38 +0000
Message-ID: <113913.patch.c182baeefd9b@nixpkgs.nixlore.dev>
In-Reply-To: <113913@nixpkgs.nixlore.dev>
References: <113913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113913/commits/c182baeefd9b2a4dac5593837dc177b2fa8c1977
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...1-build-add-systemd-unit-dir-options.patch | 49 ++++++++++++++++++
 pkgs/os-specific/linux/uresourced/default.nix | 51 +++++++++++++++++++
 .../linux/uresourced/fix-paths.patch          | 11 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 113 insertions(+)
 create mode 100644 pkgs/os-specific/linux/uresourced/0001-build-add-systemd-unit-dir-options.patch
 create mode 100644 pkgs/os-specific/linux/uresourced/default.nix
 create mode 100644 pkgs/os-specific/linux/uresourced/fix-paths.patch

diff --git a/pkgs/os-specific/linux/uresourced/0001-build-add-systemd-unit-dir-options.patch b/pkgs/os-specific/linux/uresourced/0001-build-add-systemd-unit-dir-options.patch
new file mode 100644
index 000000000000..22555ac54ba5
--- /dev/null
+++ b/pkgs/os-specific/linux/uresourced/0001-build-add-systemd-unit-dir-options.patch
@@ -0,0 +1,49 @@
+From fba01d7b4d5927f511afc8be0699eb5439cc6b86 Mon Sep 17 00:00:00 2001
+From: WORLDofPEACE <worldofpeace@protonmail.ch>
+Date: Sun, 21 Feb 2021 09:07:59 -0500
+Subject: [PATCH] build: add systemd unit dir options
+
+Also use define variable only for systemdunitdir.
+---
+ meson.build       | 15 +++++++++++++--
+ meson_options.txt |  2 ++
+ 2 files changed, 15 insertions(+), 2 deletions(-)
+ create mode 100644 meson_options.txt
+
+diff --git a/meson.build b/meson.build
+index fa3a5de..8d29bb9 100644
+--- a/meson.build
++++ b/meson.build
+@@ -26,8 +26,19 @@ libexecdir = join_paths(get_option('prefix'), get_option('libexecdir'))
+ gnome  = import('gnome')
+ 
+ systemd_dep = dependency('systemd')
+-systemd_userunitdir = systemd_dep.get_pkgconfig_variable('systemduserunitdir')
+-systemd_systemunitdir = systemd_dep.get_pkgconfig_variable('systemdsystemunitdir')
++
++if get_option('systemdsystemunitdir') != ''
++  systemd_systemunitdir = get_option('systemdsystemunitdir')
++else
++  systemd_systemunitdir = systemd_dep.get_pkgconfig_variable('systemdsystemunitdir')
++endif
++
++if get_option('systemduserunitdir') != ''
++  systemd_userunitdir = get_option('systemduserunitdir')
++else
++  systemd_userunitdir = systemd_dep.get_pkgconfig_variable('systemduserunitdir',
++                                                           define_variable: ['prefix', get_option('prefix')])
++endif
+ 
+ # Detect whether we have memory_recursiveprot
+ if systemd_dep.version().version_compare('>=247')
+diff --git a/meson_options.txt b/meson_options.txt
+new file mode 100644
+index 0000000..456d057
+--- /dev/null
++++ b/meson_options.txt
+@@ -0,0 +1,2 @@
++option('systemdsystemunitdir', type: 'string', value: '', description: 'Directory for systemd service files.')
++option('systemduserunitdir', type: 'string', value: '', description: 'Directory for systemd user service files.')
+-- 
+2.30.0
+
diff --git a/pkgs/os-specific/linux/uresourced/default.nix b/pkgs/os-specific/linux/uresourced/default.nix
new file mode 100644
index 000000000000..64da8df5f9c0
--- /dev/null
+++ b/pkgs/os-specific/linux/uresourced/default.nix
@@ -0,0 +1,51 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, glib
+, systemd
+, meson
+, ninja
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "uresourced";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "benzea";
+    repo = "uresourced";
+    rev = "v${version}";
+    sha256 = "QYvCqoFIlP/nLNp/cf4zPjMgPAsMc9nVegS36sMloqQ=";
+  };
+
+  patches = [
+   ./0001-build-add-systemd-unit-dir-options.patch
+   ./fix-paths.patch
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    systemd
+  ];
+
+  mesonFlags = [
+    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "-Dsysconfdir=/etc"
+  ];
+
+  meta = with lib; {
+    description = "Dynamically allocate resources to the active user";
+    homepage = "https://gitlab.freedesktop.org/benzea/uresourced";
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ worldofpeace ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/uresourced/fix-paths.patch b/pkgs/os-specific/linux/uresourced/fix-paths.patch
new file mode 100644
index 000000000000..9d12859aed92
--- /dev/null
+++ b/pkgs/os-specific/linux/uresourced/fix-paths.patch
@@ -0,0 +1,11 @@
+diff --git a/data/meson.build b/data/meson.build
+index b95e997..12d76b4 100644
+--- a/data/meson.build
++++ b/data/meson.build
+@@ -11,5 +11,5 @@ install_data(['org.freedesktop.UResourced.conf'],
+ 
+ install_data(
+     'uresourced.conf',
+-    install_dir: sysconfdir
++    install_dir: join_paths(get_option('prefix'), 'etc')
+ )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9edb546f7969..9085946afe90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8656,6 +8656,8 @@ in
 
   ursadb = callPackage ../servers/ursadb {};
 
+  uresourced = callPackage ../os-specific/linux/uresourced { };
+
   usbmuxd = callPackage ../tools/misc/usbmuxd {};
 
   usync = callPackage ../applications/misc/usync { };
