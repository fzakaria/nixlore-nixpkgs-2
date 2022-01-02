From: "cwyc" <16950437+cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] reverse module loading order (will squash before committing)
Date: Sun, 02 Jan 2022 23:13:11 +0000
Message-ID: <153275.patch.5c5b68c3af5d@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275/commits/5c5b68c3af5d78c7a96402ac4a440d79fb0dc77b
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh |  2 +-
 .../gdk-pixbuf/multiple-module-files.patch         | 14 +++++++++-----
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
index 045407c4637d..49cb63229f53 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
@@ -11,7 +11,7 @@ addEnvHooks "${targetOffset:?}" find_gio_modules
 
 gappsWrapperArgsHook() {
     if [ -n "$GDK_PIXBUF_MODULE_FILE" ]; then
-        gappsWrapperArgs+=(--suffix GDK_PIXBUF_MODULE_FILE : "$GDK_PIXBUF_MODULE_FILE")
+        gappsWrapperArgs+=(--prefix GDK_PIXBUF_MODULE_FILE : "$GDK_PIXBUF_MODULE_FILE")
     fi
 
     if [ -n "$GSETTINGS_SCHEMAS_PATH" ]; then
diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files.patch b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files.patch
index f74e2bfd7045..f1674959b204 100644
--- a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files.patch
+++ b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files.patch
@@ -1,8 +1,8 @@
 diff --git a/gdk-pixbuf/gdk-pixbuf-io.c b/gdk-pixbuf/gdk-pixbuf-io.c
-index 182781178..67b844ea1 100644
+index 1827811..eda0c29 100644
 --- a/gdk-pixbuf/gdk-pixbuf-io.c
 +++ b/gdk-pixbuf/gdk-pixbuf-io.c
-@@ -668,13 +668,21 @@ static gboolean
+@@ -668,13 +668,24 @@ static gboolean
  gdk_pixbuf_io_init (void)
  {
  	char *module_file;
@@ -14,9 +14,12 @@ index 182781178..67b844ea1 100644
  	module_file = gdk_pixbuf_get_module_file ();
 +	gchar **files = g_strsplit(module_file, ":", -1);
 +
-+	for(gchar **file = files; *file != NULL; file++){
-+		if(**file != NULL){
-+			ret |= gdk_pixbuf_io_init_modules (*file, NULL);
++	int num_files = 0;
++	while(files[num_files] != NULL) num_files++;
++
++	for(int i = num_files - 1; i >= 0; i--){ /* reverse iteration so earlier files have precedence */
++		if(files[i][0] != '\0'){ /* :: yields an empty split string, we should ignore */
++			ret |= gdk_pixbuf_io_init_modules (files[i], NULL);
 +		}
 +	}
 +
@@ -26,3 +29,4 @@ index 182781178..67b844ea1 100644
  	g_free (module_file);
  	return ret;
  }
+ 
\ No newline at end of file
