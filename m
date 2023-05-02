From: "ralismark" <13449732+ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdbusmenu: require glib-2.0 in pkg-config
Date: Tue, 02 May 2023 05:17:37 +0000
Message-ID: <229404.patch.3fe4a8820c73@nixpkgs.nixlore.dev>
In-Reply-To: <229404@nixpkgs.nixlore.dev>
References: <229404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229404/commits/3fe4a8820c73197704b71e94afff000721543fca
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdbusmenu-glib has headers which include <glib.h>, but does not
declare glib as a dependency. This causes include errors if you try to
build with just libdbusmenu-glib.
---
 pkgs/development/libraries/libdbusmenu/default.nix    |  4 ++++
 .../libraries/libdbusmenu/requires-glib.patch         | 11 +++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/libdbusmenu/requires-glib.patch

diff --git a/pkgs/development/libraries/libdbusmenu/default.nix b/pkgs/development/libraries/libdbusmenu/default.nix
index 9efea659a651..5143372d2b0d 100644
--- a/pkgs/development/libraries/libdbusmenu/default.nix
+++ b/pkgs/development/libraries/libdbusmenu/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
       "3" = gtk3;
     }.${gtkVersion} or (throw "unknown GTK version ${gtkVersion}");
 
+  patches = [
+    ./requires-glib.patch
+  ];
+
   postPatch = ''
     for f in {configure,ltmain.sh,m4/libtool.m4}; do
       substituteInPlace $f \
diff --git a/pkgs/development/libraries/libdbusmenu/requires-glib.patch b/pkgs/development/libraries/libdbusmenu/requires-glib.patch
new file mode 100644
index 000000000000..53cad2cf018f
--- /dev/null
+++ b/pkgs/development/libraries/libdbusmenu/requires-glib.patch
@@ -0,0 +1,11 @@
+--- a/libdbusmenu-glib/dbusmenu-glib-0.4.pc.in
++++ b/libdbusmenu-glib/dbusmenu-glib-0.4.pc.in
+@@ -5,7 +5,7 @@
+ includedir=@includedir@
+
+ Cflags: -I${includedir}/libdbusmenu-glib-0.4
+-Requires:
++Requires: glib-2.0
+ Libs: -L${libdir} -ldbusmenu-glib
+
+ Name: libdbusmenu-glib
