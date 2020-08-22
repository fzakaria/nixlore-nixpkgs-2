From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: fixup musl support
Date: Sat, 22 Aug 2020 17:33:38 +0000
Message-ID: <96018.patch.ef91d1839055@nixpkgs.nixlore.dev>
In-Reply-To: <96018@nixpkgs.nixlore.dev>
References: <96018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96018/commits/ef91d18390552586b8e93d9f8f83daaacc385484
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/development/libraries/glib/default.nix   |  3 ++
 .../libraries/glib/fixup-musl-error.patch     | 39 ++++++++++++++
 .../libraries/glib/musl_flags_to_string.patch | 21 ++++++++
 .../libraries/glib/optional-deps.patch        | 52 +++++++++++++++++++
 4 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/libraries/glib/fixup-musl-error.patch
 create mode 100644 pkgs/development/libraries/glib/musl_flags_to_string.patch
 create mode 100644 pkgs/development/libraries/glib/optional-deps.patch

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index f7b0667741d3..9215b46eaa90 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -60,6 +60,9 @@ stdenv.mkDerivation rec {
   ] ++ optionals stdenv.hostPlatform.isMusl [
     ./quark_init_on_demand.patch
     ./gobject_init_on_demand.patch
+    ./fixup-musl-error.patch
+    ./musl_flags_to_string.patch
+    ./optional-deps.patch
   ] ++ [
     ./schema-override-variable.patch
 
diff --git a/pkgs/development/libraries/glib/fixup-musl-error.patch b/pkgs/development/libraries/glib/fixup-musl-error.patch
new file mode 100644
index 000000000000..00ac84ad0c55
--- /dev/null
+++ b/pkgs/development/libraries/glib/fixup-musl-error.patch
@@ -0,0 +1,39 @@
+diff -Nur a/meson.build b/meson.build
+--- a/meson.build	2020-04-12 19:03:14.161765543 +0000
++++ b/meson.build	2020-04-12 19:03:38.321852667 +0000
+@@ -1343,7 +1343,7 @@
+           f (&i);
+           return 0;
+         }''',
+-        args: ['-Werror'],
++        args: [],
+         name : 'GCC size_t typedef is short'),
+     'int': g_sizet_compatibility['int'] and cc.compiles(
+         '''#include <stddef.h>
+@@ -1353,7 +1353,7 @@
+           f (&i);
+           return 0;
+         }''',
+-        args: ['-Werror'],
++        args: [],
+         name : 'GCC size_t typedef is int'),
+     'long': g_sizet_compatibility['long'] and cc.compiles(
+         '''#include <stddef.h>
+@@ -1363,7 +1363,7 @@
+           f (&i);
+           return 0;
+         }''',
+-        args: ['-Werror'],
++        args: [],
+         name : 'GCC size_t typedef is long'),
+     'long long': g_sizet_compatibility['long long'] and cc.compiles(
+         '''#include <stddef.h>
+@@ -1373,7 +1373,7 @@
+           f (&i);
+           return 0;
+         }''',
+-        args: ['-Werror'],
++        args: [],
+         name : 'GCC size_t typedef is long long'),
+   }
+ endif
diff --git a/pkgs/development/libraries/glib/musl_flags_to_string.patch b/pkgs/development/libraries/glib/musl_flags_to_string.patch
new file mode 100644
index 000000000000..2ef9e818f105
--- /dev/null
+++ b/pkgs/development/libraries/glib/musl_flags_to_string.patch
@@ -0,0 +1,21 @@
+diff -Nur a/gio/gdbusmessage.c b/gio/gdbusmessage.c
+--- a/gio/gdbusmessage.c	2020-03-11 12:21:39.000000000 +0000
++++ b/gio/gdbusmessage.c	2020-04-12 19:22:00.580827616 +0000
+@@ -3396,7 +3396,7 @@
+ /* ---------------------------------------------------------------------------------------------------- */
+ 
+ static gchar *
+-flags_to_string (GType flags_type, guint value)
++gflags_to_string (GType flags_type, guint value)
+ {
+   GString *s;
+   GFlagsClass *klass;
+@@ -3497,7 +3497,7 @@
+   s = _g_dbus_enum_to_string (G_TYPE_DBUS_MESSAGE_TYPE, message->type);
+   g_string_append_printf (str, "%*sType:    %s\n", indent, "", s);
+   g_free (s);
+-  s = flags_to_string (G_TYPE_DBUS_MESSAGE_FLAGS, message->flags);
++  s = gflags_to_string (G_TYPE_DBUS_MESSAGE_FLAGS, message->flags);
+   g_string_append_printf (str, "%*sFlags:   %s\n", indent, "", s);
+   g_free (s);
+   g_string_append_printf (str, "%*sVersion: %d\n", indent, "", message->major_protocol_version);
diff --git a/pkgs/development/libraries/glib/optional-deps.patch b/pkgs/development/libraries/glib/optional-deps.patch
new file mode 100644
index 000000000000..b9e5319000ef
--- /dev/null
+++ b/pkgs/development/libraries/glib/optional-deps.patch
@@ -0,0 +1,52 @@
+diff -Nur a/gio/meson.build b/gio/meson.build
+--- a/gio/meson.build	2020-04-12 19:22:33.627946786 +0000
++++ b/gio/meson.build	2020-04-12 19:35:51.519334523 +0000
+@@ -796,7 +796,7 @@
+   install : true,
+   include_directories : [configinc, gioinc],
+   #  '$(gio_win32_res_ldflag)',
+-  dependencies : [libz_dep, libdl_dep, libmount_dep, libglib_dep,
++  dependencies : [libz_dep, libdl_dep, libmount_dep, libblkid_dep, libuuid_dep, libglib_dep,
+                   libgobject_dep, libgmodule_dep, selinux_dep, xattr_dep,
+                   platform_deps, network_libs],
+   c_args : gio_c_args,
+diff -Nur a/meson.build b/meson.build
+--- a/meson.build	2020-04-12 19:22:33.628946790 +0000
++++ b/meson.build	2020-04-12 19:35:33.803250290 +0000
+@@ -1933,6 +1933,16 @@
+   libmount_dep = dependency('mount', version : '>=2.23', required : get_option('libmount'))
+   glib_conf.set('HAVE_LIBMOUNT', libmount_dep.found())
+ endif
++libblkid_dep = []
++if host_system == 'linux'
++  libblkid_dep = dependency('blkid', version : '>=2.23', required : get_option('libblkid'))
++  glib_conf.set('HAVE_LIBBLKID', libblkid_dep.found())
++endif
++libuuid_dep = []
++if host_system == 'linux'
++  libuuid_dep = dependency('uuid', version : '>=2.23', required : get_option('libuuid'))
++  glib_conf.set('HAVE_LIBUUID', libuuid_dep.found())
++endif
+ 
+ if host_system == 'windows'
+   winsock2 = cc.find_library('ws2_32')
+diff -Nur a/meson_options.txt b/meson_options.txt
+--- a/meson_options.txt	2020-04-12 19:22:33.628946790 +0000
++++ b/meson_options.txt	2020-04-12 19:39:16.143307410 +0000
+@@ -39,6 +39,16 @@
+        value : 'auto',
+        description : 'build with libmount support')
+ 
++option('libblkid',
++       type : 'feature',
++       value : 'auto',
++       description : 'build with libblkid support')
++
++option('libuuid',
++       type : 'feature',
++       value : 'auto',
++       description : 'build with libuuid support')
++
+ option('internal_pcre',
+        type : 'boolean',
+        value : false,
