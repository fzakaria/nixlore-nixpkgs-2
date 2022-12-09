From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python2Packages.pygobject2: move to python2-modules
Date: Fri, 09 Dec 2022 20:28:21 +0000
Message-ID: <205369.patch.5efd8de503ef@nixpkgs.nixlore.dev>
In-Reply-To: <205369@nixpkgs.nixlore.dev>
References: <205369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205369/commits/5efd8de503ef713b7f80148d03cde0aeb852ef8d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygobject/default.nix      | 47 ----------
 .../pygobject/pygobject-2.0-fix-darwin.patch  | 88 -------------------
 .../python2-modules/pygobject/default.nix     | 48 ++++++++++
 .../pygobject/pygobject-2.0-fix-darwin.patch  | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 -
 pkgs/top-level/python2-packages.nix           |  2 +
 6 files changed, 138 insertions(+), 137 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pygobject/default.nix
 delete mode 100644 pkgs/development/python-modules/pygobject/pygobject-2.0-fix-darwin.patch
 create mode 100644 pkgs/development/python2-modules/pygobject/default.nix
 create mode 100644 pkgs/development/python2-modules/pygobject/pygobject-2.0-fix-darwin.patch

diff --git a/pkgs/development/python-modules/pygobject/default.nix b/pkgs/development/python-modules/pygobject/default.nix
deleted file mode 100644
index 14acb15e03b5..000000000000
--- a/pkgs/development/python-modules/pygobject/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib, stdenv, fetchurl, fetchpatch, python, buildPythonPackage, pkg-config, glib, isPy3k, pythonAtLeast }:
-
-buildPythonPackage rec {
-  pname = "pygobject";
-  version = "2.28.7";
-  format = "other";
-  disabled = pythonAtLeast "3.9";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/pygobject/2.28/${pname}-${version}.tar.xz";
-    sha256 = "0nkam61rsn7y3wik3vw46wk5q2cjfh2iph57hl9m39rc8jijb7dv";
-  };
-
-  outputs = [ "out" "devdoc" ];
-
-  patches = lib.optionals stdenv.isDarwin [
-    ./pygobject-2.0-fix-darwin.patch
-    (fetchpatch {
-      url = "https://github.com/macports/macports-ports/raw/f2975d5bbbc2459c661905c5a850cc661fa32f55/python/py-gobject/files/py-gobject-dynamic_lookup-11.patch";
-      sha256 = "sha256-mtlyu+La3+iC5iQAmVJzDA5E35XGaRQy/EKXzvrWRCg=";
-      extraPrefix = "";
-    })
-  ];
-
-  configureFlags = [ "--disable-introspection" ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ glib ];
-
-  # in a "normal" setup, pygobject and pygtk are installed into the
-  # same site-packages: we need a pth file for both. pygtk.py would be
-  # used to select a specific version, in our setup it should have no
-  # effect, but we leave it in case somebody expects and calls it.
-  postInstall = lib.optionalString (!isPy3k) ''
-    mv $out/lib/${python.libPrefix}/site-packages/{pygtk.pth,${pname}-${version}.pth}
-
-    # Prevent wrapping of codegen files as these are meant to be
-    # executed by the python program
-    chmod a-x $out/share/pygobject/*/codegen/*.py
-  '';
-
-  meta = with lib; {
-    homepage = "https://pygobject.readthedocs.io/";
-    description = "Python bindings for GLib";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/python-modules/pygobject/pygobject-2.0-fix-darwin.patch b/pkgs/development/python-modules/pygobject/pygobject-2.0-fix-darwin.patch
deleted file mode 100644
index 7fef05262f4d..000000000000
--- a/pkgs/development/python-modules/pygobject/pygobject-2.0-fix-darwin.patch
+++ /dev/null
@@ -1,88 +0,0 @@
---- a/gio/unix-types.defs
-+++ b/gio/unix-types.defs
-@@ -7,18 +7,6 @@
-   (gtype-id "G_TYPE_UNIX_CONNECTION")
- )
- 
--(define-object DesktopAppInfo
--  (docstring
--  "DesktopAppInfo(desktop_id) -> gio.unix.DesktopAppInfo\n\n"
--  "gio.Unix.DesktopAppInfo is an implementation of gio.AppInfo\n"
--  "based on desktop files."
--  )
--  (in-module "giounix")
--  (parent "GObject")
--  (c-name "GDesktopAppInfo")
--  (gtype-id "G_TYPE_DESKTOP_APP_INFO")
--)
--
- (define-object FDMessage
-   (in-module "giounix")
-   (parent "GSocketControlMessage")
---- a/gio/unix.defs
-+++ b/gio/unix.defs
-@@ -32,54 +32,6 @@
- 
- 
- 
--;; From gdesktopappinfo.h
--
--(define-function desktop_app_info_get_type
--  (c-name "g_desktop_app_info_get_type")
--  (return-type "GType")
--)
--
--(define-function desktop_app_info_new_from_filename
--  (c-name "g_desktop_app_info_new_from_filename")
--  (return-type "GDesktopAppInfo*")
--  (parameters
--    '("const-char*" "filename")
--  )
--)
--
--(define-function g_desktop_app_info_new_from_keyfile
--  (c-name "g_desktop_app_info_new_from_keyfile")
--  (return-type "GDesktopAppInfo*")
--  (parameters
--    '("GKeyFile*" "key_file")
--  )
--)
--
--(define-function desktop_app_info_new
--  (c-name "g_desktop_app_info_new")
--  (is-constructor-of "GDesktopAppInfo")
--  (return-type "GDesktopAppInfo*")
--  (parameters
--    '("const-char*" "desktop_id")
--  )
--)
--
--(define-method get_is_hidden
--  (of-object "GDesktopAppInfo")
--  (c-name "g_desktop_app_info_get_is_hidden")
--  (return-type "gboolean")
--)
--
--(define-function desktop_app_info_set_desktop_env
--  (c-name "g_desktop_app_info_set_desktop_env")
--  (return-type "none")
--  (parameters
--    '("const-char*" "desktop_env")
--  )
--)
--
--
--
- ;; From gunixfdmessage.h
- 
- (define-function g_unix_fd_message_get_type
---- a/gio/unix.override
-+++ b/gio/unix.override
-@@ -24,7 +24,6 @@
- #define NO_IMPORT_PYGOBJECT
- #include <pygobject.h>
- #include <gio/gio.h>
--#include <gio/gdesktopappinfo.h>
- #include <gio/gunixinputstream.h>
- #include <gio/gunixmounts.h>
- #include <gio/gunixoutputstream.h>
diff --git a/pkgs/development/python2-modules/pygobject/default.nix b/pkgs/development/python2-modules/pygobject/default.nix
new file mode 100644
index 000000000000..2a09002976b2
--- /dev/null
+++ b/pkgs/development/python2-modules/pygobject/default.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchurl, fetchpatch, python, buildPythonPackage, pkg-config, glib, isPy3k, pythonAtLeast }:
+
+buildPythonPackage rec {
+  pname = "pygobject";
+  version = "2.28.7";
+  format = "other";
+  disabled = pythonAtLeast "3.9";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/pygobject/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "0nkam61rsn7y3wik3vw46wk5q2cjfh2iph57hl9m39rc8jijb7dv";
+  };
+
+  outputs = [ "out" "devdoc" ];
+
+  patches = lib.optionals stdenv.isDarwin [
+    ./pygobject-2.0-fix-darwin.patch
+    (fetchpatch {
+      url = "https://github.com/macports/macports-ports/raw/f2975d5bbbc2459c661905c5a850cc661fa32f55/python/py-gobject/files/py-gobject-dynamic_lookup-11.patch";
+      sha256 = "sha256-mtlyu+La3+iC5iQAmVJzDA5E35XGaRQy/EKXzvrWRCg=";
+      extraPrefix = "";
+    })
+  ];
+
+  configureFlags = [ "--disable-introspection" ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ glib ];
+
+  # in a "normal" setup, pygobject and pygtk are installed into the
+  # same site-packages: we need a pth file for both. pygtk.py would be
+  # used to select a specific version, in our setup it should have no
+  # effect, but we leave it in case somebody expects and calls it.
+  postInstall = lib.optionalString (!isPy3k) ''
+    mv $out/${python.sitePackages}/{pygtk.pth,${pname}-${version}.pth}
+
+    # Prevent wrapping of codegen files as these are meant to be
+    # executed by the python program
+    chmod a-x $out/share/pygobject/*/codegen/*.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://pygobject.readthedocs.io/";
+    description = "Python bindings for GLib";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python2-modules/pygobject/pygobject-2.0-fix-darwin.patch b/pkgs/development/python2-modules/pygobject/pygobject-2.0-fix-darwin.patch
new file mode 100644
index 000000000000..7fef05262f4d
--- /dev/null
+++ b/pkgs/development/python2-modules/pygobject/pygobject-2.0-fix-darwin.patch
@@ -0,0 +1,88 @@
+--- a/gio/unix-types.defs
++++ b/gio/unix-types.defs
+@@ -7,18 +7,6 @@
+   (gtype-id "G_TYPE_UNIX_CONNECTION")
+ )
+ 
+-(define-object DesktopAppInfo
+-  (docstring
+-  "DesktopAppInfo(desktop_id) -> gio.unix.DesktopAppInfo\n\n"
+-  "gio.Unix.DesktopAppInfo is an implementation of gio.AppInfo\n"
+-  "based on desktop files."
+-  )
+-  (in-module "giounix")
+-  (parent "GObject")
+-  (c-name "GDesktopAppInfo")
+-  (gtype-id "G_TYPE_DESKTOP_APP_INFO")
+-)
+-
+ (define-object FDMessage
+   (in-module "giounix")
+   (parent "GSocketControlMessage")
+--- a/gio/unix.defs
++++ b/gio/unix.defs
+@@ -32,54 +32,6 @@
+ 
+ 
+ 
+-;; From gdesktopappinfo.h
+-
+-(define-function desktop_app_info_get_type
+-  (c-name "g_desktop_app_info_get_type")
+-  (return-type "GType")
+-)
+-
+-(define-function desktop_app_info_new_from_filename
+-  (c-name "g_desktop_app_info_new_from_filename")
+-  (return-type "GDesktopAppInfo*")
+-  (parameters
+-    '("const-char*" "filename")
+-  )
+-)
+-
+-(define-function g_desktop_app_info_new_from_keyfile
+-  (c-name "g_desktop_app_info_new_from_keyfile")
+-  (return-type "GDesktopAppInfo*")
+-  (parameters
+-    '("GKeyFile*" "key_file")
+-  )
+-)
+-
+-(define-function desktop_app_info_new
+-  (c-name "g_desktop_app_info_new")
+-  (is-constructor-of "GDesktopAppInfo")
+-  (return-type "GDesktopAppInfo*")
+-  (parameters
+-    '("const-char*" "desktop_id")
+-  )
+-)
+-
+-(define-method get_is_hidden
+-  (of-object "GDesktopAppInfo")
+-  (c-name "g_desktop_app_info_get_is_hidden")
+-  (return-type "gboolean")
+-)
+-
+-(define-function desktop_app_info_set_desktop_env
+-  (c-name "g_desktop_app_info_set_desktop_env")
+-  (return-type "none")
+-  (parameters
+-    '("const-char*" "desktop_env")
+-  )
+-)
+-
+-
+-
+ ;; From gunixfdmessage.h
+ 
+ (define-function g_unix_fd_message_get_type
+--- a/gio/unix.override
++++ b/gio/unix.override
+@@ -24,7 +24,6 @@
+ #define NO_IMPORT_PYGOBJECT
+ #include <pygobject.h>
+ #include <gio/gio.h>
+-#include <gio/gdesktopappinfo.h>
+ #include <gio/gunixinputstream.h>
+ #include <gio/gunixmounts.h>
+ #include <gio/gunixoutputstream.h>
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 821073b9c781..30d2c3c5e0d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7918,8 +7918,6 @@ self: super: with self; {
 
   pygmt = callPackage ../development/python-modules/pygmt { };
 
-  pygobject2 = callPackage ../development/python-modules/pygobject { };
-
   pygobject3 = callPackage ../development/python-modules/pygobject/3.nix {
     # inherit (pkgs) meson won't work because it won't be spliced
     inherit (pkgs.buildPackages) meson;
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index a8b09c146aed..c5f47d24f7ad 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -43,6 +43,8 @@ with self; with super; {
     inherit (pkgs.buildPackages) meson;
   };
 
+  pygobject2 = callPackage ../development/python2-modules/pygobject { };
+
   pygtk = callPackage ../development/python2-modules/pygtk { };
 
   pyparsing = callPackage ../development/python2-modules/pyparsing { };
