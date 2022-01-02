From: "cwyc" <16950437+cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] gdk-pixbuf: multiple module files patches gdk-pixbuf to accept multiple module files in $GDK_PIXBUF_MODULE_FILE, separated by ":"
Date: Sun, 02 Jan 2022 23:13:10 +0000
Message-ID: <153275.patch.b079a65c0c0b@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275/commits/b079a65c0c0b13d8d396a84f8abe2e2403dd0300
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wrap-gapps-hook/wrap-gapps-hook.sh        |  2 +-
 .../libraries/gdk-pixbuf/default.nix          |  2 ++
 .../gdk-pixbuf/multiple-module-files.patch    | 28 +++++++++++++++++++
 .../libraries/gdk-pixbuf/setup-hook.sh        |  5 +---
 4 files changed, 32 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/gdk-pixbuf/multiple-module-files.patch

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
index 0acf4a8e6f8d..045407c4637d 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
@@ -11,7 +11,7 @@ addEnvHooks "${targetOffset:?}" find_gio_modules
 
 gappsWrapperArgsHook() {
     if [ -n "$GDK_PIXBUF_MODULE_FILE" ]; then
-        gappsWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")
+        gappsWrapperArgs+=(--suffix GDK_PIXBUF_MODULE_FILE : "$GDK_PIXBUF_MODULE_FILE")
     fi
 
     if [ -n "$GSETTINGS_SCHEMAS_PATH" ]; then
diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index cbed6a62a3c5..65746c2199c3 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
   patches = [
     # Move installed tests to a separate output
     ./installed-tests-path.patch
+    # Allow for multiple loader.cache files specified in $GDK_PIXBUF_MODULE_FILE, delimited by ":"
+    ./multiple-module-files.patch
   ];
 
   # gdk-pixbuf-thumbnailer is not wrapped therefore strictDeps will work
diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files.patch b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files.patch
new file mode 100644
index 000000000000..f74e2bfd7045
--- /dev/null
+++ b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files.patch
@@ -0,0 +1,28 @@
+diff --git a/gdk-pixbuf/gdk-pixbuf-io.c b/gdk-pixbuf/gdk-pixbuf-io.c
+index 182781178..67b844ea1 100644
+--- a/gdk-pixbuf/gdk-pixbuf-io.c
++++ b/gdk-pixbuf/gdk-pixbuf-io.c
+@@ -668,13 +668,21 @@ static gboolean
+ gdk_pixbuf_io_init (void)
+ {
+ 	char *module_file;
+-	gboolean ret;
++	gboolean ret = FALSE;
+ 
+ 	gdk_pixbuf_io_init_builtin ();
+ #ifdef USE_GMODULE
+ 	module_file = gdk_pixbuf_get_module_file ();
++	gchar **files = g_strsplit(module_file, ":", -1);
++
++	for(gchar **file = files; *file != NULL; file++){
++		if(**file != NULL){
++			ret |= gdk_pixbuf_io_init_modules (*file, NULL);
++		}
++	}
++
++	g_strfreev(files);
+ #endif
+-	ret = gdk_pixbuf_io_init_modules (module_file, NULL);
+ 	g_free (module_file);
+ 	return ret;
+ }
diff --git a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
index ecf9793b91f6..60ffa147d818 100644
--- a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
+++ b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
@@ -1,12 +1,9 @@
 findGdkPixbufLoaders() {
 
-    # choose the longest loaders.cache
     local loadersCache="$1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
     if [[ -f "$loadersCache" ]]; then
         if [[ -f "${GDK_PIXBUF_MODULE_FILE-}" ]]; then
-            if (( "$(cat "$loadersCache" | wc -l)" > "$(cat "$GDK_PIXBUF_MODULE_FILE" | wc -l)" )); then
-                export GDK_PIXBUF_MODULE_FILE="$loadersCache"
-            fi
+            export GDK_PIXBUF_MODULE_FILE="$loadersCache":$GDK_PIXBUF_MODULE_FILE
         else
             export GDK_PIXBUF_MODULE_FILE="$loadersCache"
         fi
