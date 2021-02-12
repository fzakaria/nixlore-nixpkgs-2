From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbus-broker: 22 -> 26
Date: Fri, 12 Feb 2021 10:29:06 +0000
Message-ID: <112879.patch.7d69145adbd3@nixpkgs.nixlore.dev>
In-Reply-To: <112879@nixpkgs.nixlore.dev>
References: <112879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112879/commits/7d69145adbd339220ce39a0bd63544b9e57f23b4
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add me as maintainer
* add system-console-users
* fix-paths.patch
  This I'm not 100% on.
  We make it so the systemd service isn't configured to have
  /run/current-system/sw/share in XDG_DATA_DIRS, and dbus-broker falls
  back to /usr/share. This makes it so nothing will get launched
  from /run/current-system/sw/share, and everything is limited to the
  configs (and how I believe this should be working). However, I have
  suspicion that maybe dbus-daemon knows about /run/current-system/sw/share.
---
 .../os-specific/linux/dbus-broker/default.nix | 55 ++++++++++++++-----
 .../linux/dbus-broker/fix-paths.patch         | 16 ++++++
 2 files changed, 58 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/os-specific/linux/dbus-broker/fix-paths.patch

diff --git a/pkgs/os-specific/linux/dbus-broker/default.nix b/pkgs/os-specific/linux/dbus-broker/default.nix
index bffc90260c18..647aaa7a60f2 100644
--- a/pkgs/os-specific/linux/dbus-broker/default.nix
+++ b/pkgs/os-specific/linux/dbus-broker/default.nix
@@ -1,21 +1,50 @@
-{ lib, stdenv, fetchFromGitHub, docutils, meson, ninja, pkg-config
-, dbus, linuxHeaders, systemd }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, docutils
+, meson
+, ninja
+, pkg-config
+, dbus
+, linuxHeaders
+, systemd
+}:
 
 stdenv.mkDerivation rec {
   pname = "dbus-broker";
-  version = "22";
+  version = "26";
 
   src = fetchFromGitHub {
-    owner  = "bus1";
-    repo   = "dbus-broker";
-    rev    = "v${version}";
-    sha256 = "0vxr73afix5wjxy8g4cckwhl242rrlazm52673iwmdyfz5nskj2x";
+    owner = "bus1";
+    repo = "dbus-broker";
+    rev = "v${version}";
+    sha256 = "QjYjAvnLgMRL/4Jj1XBXl9z47zVHclOqZrAF2khC424=";
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ docutils meson ninja pkg-config ];
+  patches = [
+    # Make launcher.c use nixos dbus configuration paths
+    # In the future the buildsystem should allow us to configure the **default**
+    # (as there is a --config-file cmdline)
+    ./fix-paths.patch
+  ];
 
-  buildInputs = [ dbus linuxHeaders systemd ];
+  mesonFlags = [
+    "-D=system-console-users=gdm,sddm,lightdm"
+  ];
+
+  nativeBuildInputs = [
+    docutils
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    linuxHeaders
+    systemd
+  ];
 
   PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
   PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
@@ -32,9 +61,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Linux D-Bus Message Broker";
-    homepage    = "https://github.com/bus1/dbus-broker/wiki";
-    license     = licenses.asl20;
-    platforms   = platforms.linux;
-    maintainers = with maintainers; [ peterhoeg ];
+    homepage = "https://github.com/bus1/dbus-broker/wiki";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ peterhoeg worldofpeace ];
   };
 }
diff --git a/pkgs/os-specific/linux/dbus-broker/fix-paths.patch b/pkgs/os-specific/linux/dbus-broker/fix-paths.patch
new file mode 100644
index 000000000000..7b155bcd965f
--- /dev/null
+++ b/pkgs/os-specific/linux/dbus-broker/fix-paths.patch
@@ -0,0 +1,16 @@
+diff --git a/src/launch/launcher.c b/src/launch/launcher.c
+index 5ba9b77..e338d92 100644
+--- a/src/launch/launcher.c
++++ b/src/launch/launcher.c
+@@ -1007,9 +1007,9 @@ static int launcher_parse_config(Launcher *launcher, ConfigRoot **rootp, NSSCach
+         if (launcher->configfile)
+                 configfile = launcher->configfile;
+         else if (launcher->user_scope)
+-                configfile = "/usr/share/dbus-1/session.conf";
++                configfile = "/etc/dbus-1/session.conf";
+         else
+-                configfile = "/usr/share/dbus-1/system.conf";
++                configfile = "/etc/dbus-1/system.conf";
+ 
+         config_parser_init(&parser);
+ 
