From: "cwyc" <16950437+cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] expanded package tests found issue: there should be a better way to report that a loader is invalid will be squashed before merge
Date: Sun, 02 Jan 2022 23:13:18 +0000
Message-ID: <153275.patch.31da251850a8@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275/commits/31da251850a8aaac519dc9a1c08213cce8d49b5e
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../multiple-module-files-test/default.nix    |  59 ++++++---
 .../multiple-module-files-test/sample.gif     | Bin 0 -> 2293 bytes
 .../multiple-module-files-test/sample.svg     |  64 ++++-----
 .../test-loader.nix                           |  18 +++
 .../test-loader/loader.c                      | 123 ++++++++++++++++++
 .../test-loader/meson.build                   |  11 ++
 .../test-loader/meson_options.txt             |   1 +
 7 files changed, 226 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/sample.gif
 create mode 100644 pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader.nix
 create mode 100644 pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/loader.c
 create mode 100644 pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/meson.build
 create mode 100644 pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/meson_options.txt

diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/default.nix b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/default.nix
index f56c0e509f22..1faaabf2f506 100644
--- a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/default.nix
@@ -1,34 +1,57 @@
 # Simple tests for multiple module files functionality.
-# In the future, would like to test precedence, more than two files, unexpected inputs/fuzzing.
-{ runCommand, gdk-pixbuf, librsvg}:
-runCommand "pixbuf-mmf-test" {} ''
+# gdk-pixbuf-thumbnailer is used as a simple, command-line consumer of loaders.
+# In the future, would like to test unexpected inputs/fuzzing.
+{ runCommand, gdk-pixbuf, librsvg, callPackage, imagemagick}:
+let
+  thumbnailer = "${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer";
+
+  pixbufloader = gdk-pixbuf + "/" + gdk-pixbuf.cacheFile;
+  svgloader = librsvg + "/" + gdk-pixbuf.cacheFile;
+  redloader = (callPackage ./test-loader.nix {outputColor="#FF0000";}) + "/" + gdk-pixbuf.cacheFile;
+  blueloader = (callPackage ./test-loader.nix {outputColor="#0000FF";}) + "/" + gdk-pixbuf.cacheFile;
+
+  svgsample = ./sample.svg;
+  gifsample = ./sample.gif;
+in runCommand "pixbuf-mmf-test" {} ''
   mkdir -p $out
   set +e
 
-  function test {
+  function svgtest {
     modulepath=$1
-    testfile=$2
-    GDK_PIXBUF_MODULE_FILE=$modulepath ${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer $testfile $out/$(basename $testfile) > /dev/null
+    GDK_PIXBUF_MODULE_FILE=$modulepath "${thumbnailer}" "${svgsample}" "$out/thumbnail.png"
   }
 
-  test ${gdk-pixbuf}/${gdk-pixbuf.cacheFile} ${./sample.svg}
-  if ! (($?)); then
-    >&2 echo "This shouldn't happen? SVG parsing succeeded even though librsvg wasn't supplied."
+  function colortest {
+    modulepath=$1
+    checkcolor=$2
+    GDK_PIXBUF_MODULE_FILE=$modulepath "${thumbnailer}" "${gifsample}" "$out/thumbnail.png"
+    "${imagemagick}/bin/convert" "$out/thumbnail.png" -resize 1x1 "$out/summarized.txt"
+    grep "$checkcolor" "$out/summarized.txt"
+  }
+
+  # sanity check
+  if svgtest "${pixbufloader}"; then
+    >&2 echo "Test failed. SVG parsing succeeded even though librsvg loader wasn't provided. This shouldn't happen?"
     exit 1
   fi
 
-  test ${gdk-pixbuf}/${gdk-pixbuf.cacheFile}:${librsvg}/${gdk-pixbuf.cacheFile} ${./sample.svg}
-  if (($?)); then
-    >&2 echo "Test failed."
-    exit 1
+  # basic check for multiple file loading
+  if ! svgtest "${pixbufloader}:${svgloader}"; then
+    >&2 echo "Test failed. Second module file couldn't be loaded."
+    exit 2
   fi
 
-  test ${librsvg}/${gdk-pixbuf.cacheFile}:${gdk-pixbuf}/${gdk-pixbuf.cacheFile} ${./sample.svg}
-  if (($?)); then
-    >&2 echo "Test failed."
-    exit 1
+  # check that priority goes to earlier entries in the list
+  if ! colortest "${redloader}:${pixbufloader}:${blueloader}" "#FF0000"; then
+    if colortest "${redloader}:${pixbufloader}:${blueloader}" "#0000FF"; then
+      >&2 echo "Test failed. Path order priority is incorrect."
+      exit 3
+    else
+      >&2 echo "Test failed. Unknown error with test loader code."
+      exit 4
+    fi
   fi
 
-  set -e
+  echo "Tests succeeded for gdk-pixbuf multiple module files patch."
   exit 0
 ''
diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/sample.gif b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/sample.gif
new file mode 100644
index 0000000000000000000000000000000000000000..46c56831391b28ef899d5f22d7afc136e8e0da08
GIT binary patch
literal 2293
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
Web=q8>nhH!j{AP<dJ78+gEas}dY<b5

literal 0
HcmV?d00001

diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/sample.svg b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/sample.svg
index 22bd85d520bc..05e6c573d490 100644
--- a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/sample.svg
+++ b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/sample.svg
@@ -2,12 +2,12 @@
 <!-- Created with Inkscape (http://www.inkscape.org/) -->
 
 <svg
-   width="500"
-   height="500"
-   viewBox="0 0 132.29166 132.29167"
+   width="100"
+   height="100"
+   viewBox="0 0 26.458332 26.458334"
    version="1.1"
    id="svg5"
-   inkscape:version="1.1.1 (3bf5ae0d25, 2021-09-20)"
+   inkscape:version="1.1.2 (0a00cf5339, 2022-02-04)"
    sodipodi:docname="sample.svg"
    xmlns:inkscape="http://www.inkscape.org/namespaces/inkscape"
    xmlns:sodipodi="http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd"
@@ -25,9 +25,9 @@
      showgrid="false"
      units="px"
      width="500px"
-     inkscape:zoom="0.64052329"
-     inkscape:cx="272.4335"
-     inkscape:cy="254.47943"
+     inkscape:zoom="1.2433833"
+     inkscape:cx="149.99397"
+     inkscape:cy="154.41738"
      inkscape:window-width="1920"
      inkscape:window-height="1043"
      inkscape:window-x="0"
@@ -41,39 +41,39 @@
      inkscape:groupmode="layer"
      id="layer1">
     <circle
-       style="fill:none;stroke:#000000;stroke-width:0.529167"
+       style="fill:none;stroke:#000000;stroke-width:0.102516"
        id="path850"
-       cx="38.309357"
-       cy="-40.626446"
-       r="29.084583"
-       transform="scale(1,-1)" />
+       cx="8.4526052"
+       cy="-8.9160681"
+       transform="scale(1,-1)"
+       r="5.6345992" />
     <circle
-       style="fill:none;stroke:#000000;stroke-width:0.529167"
+       style="fill:none;stroke:#000000;stroke-width:0.102516"
        id="circle932"
-       cx="92.564011"
-       cy="-79.005188"
-       r="29.084583"
-       transform="scale(1,-1)" />
+       cx="18.96344"
+       cy="-16.351238"
+       transform="scale(1,-1)"
+       r="5.6345992" />
     <circle
-       style="fill:none;stroke:#000000;stroke-width:0.529167"
+       style="fill:none;stroke:#000000;stroke-width:0.102516"
        id="circle934"
-       cx="40.876545"
-       cy="-90.781021"
-       r="29.084583"
-       transform="scale(1,-1)" />
+       cx="8.9499512"
+       cy="-18.632587"
+       transform="scale(1,-1)"
+       r="5.6345992" />
     <circle
-       style="fill:none;stroke:#000000;stroke-width:0.529167"
+       style="fill:none;stroke:#000000;stroke-width:0.102516"
        id="circle936"
-       cx="81.925743"
-       cy="-43.756771"
-       r="29.084583"
-       transform="scale(1,-1)" />
+       cx="16.902472"
+       cy="-9.5225096"
+       transform="scale(1,-1)"
+       r="5.6345992" />
     <circle
-       style="fill:none;stroke:#000000;stroke-width:0.529167"
+       style="fill:none;stroke:#000000;stroke-width:0.102516"
        id="circle938"
-       cx="58.809753"
-       cy="-77.635269"
-       r="29.084583"
-       transform="scale(1,-1)" />
+       cx="12.424177"
+       cy="-16.085842"
+       transform="scale(1,-1)"
+       r="5.6345992" />
   </g>
 </svg>
diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader.nix b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader.nix
new file mode 100644
index 000000000000..dae657b72070
--- /dev/null
+++ b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader.nix
@@ -0,0 +1,18 @@
+{ stdenv
+, gdk-pixbuf
+, pkg-config
+, meson
+, ninja
+, outputColor ? "#ffffff"
+}:
+stdenv.mkDerivation {
+  name = "gdk-pixbuf-test-loader";
+  src = ./test-loader;
+  buildInputs = [gdk-pixbuf];
+  nativeBuildInputs = [pkg-config meson ninja];
+  postInstall = ''
+    mkdir -p $(dirname $out/${gdk-pixbuf.cacheFile})
+    ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders $out/lib/libtest_loader.so > $out/${gdk-pixbuf.cacheFile}
+  '';
+  mesonFlags = ["-DoutputColor=${outputColor}"];
+}
\ No newline at end of file
diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/loader.c b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/loader.c
new file mode 100644
index 000000000000..59cb1c36b672
--- /dev/null
+++ b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/loader.c
@@ -0,0 +1,123 @@
+#define GDK_PIXBUF_ENABLE_BACKEND
+#include <gdk-pixbuf/gdk-pixbuf.h>
+#include <gdk-pixbuf/gdk-pixbuf-io.h>
+#undef  GDK_PIXBUF_ENABLE_BACKEND
+
+
+#ifndef PIXBUF_COLOR
+#error PIXBUF_COLOR must be set to a hex color string.
+#endif
+
+
+G_MODULE_EXPORT void fill_vtable(GdkPixbufModule* module);
+
+G_MODULE_EXPORT void fill_info(GdkPixbufFormat* info);
+
+
+typedef struct {
+    GdkPixbufModuleUpdatedFunc update_func;
+    GdkPixbufModulePreparedFunc prepare_func;
+    GdkPixbufModuleSizeFunc size_func;
+    gpointer user_data;
+} TestPixbufCtx;
+
+
+static gpointer begin_load(
+    GdkPixbufModuleSizeFunc size_func,
+    GdkPixbufModulePreparedFunc prepare_func,
+    GdkPixbufModuleUpdatedFunc update_func,
+    gpointer user_data,
+    GError** error
+) {
+    TestPixbufCtx* tpc;
+
+    tpc = g_new0(TestPixbufCtx, 1);
+    tpc->size_func = size_func;
+    tpc->prepare_func = prepare_func;
+    tpc->update_func = update_func;
+    tpc->user_data = user_data;
+
+    return tpc;
+}
+
+
+static char * xpm[] = {
+    // width, height, #colors, #chars_per_pixel
+    "1 1 1 1",
+    // palette
+    "a c " PIXBUF_COLOR,
+    // image
+    "a"
+};
+
+static gboolean stop_load(gpointer context, GError** error) {
+    TestPixbufCtx* tpc = (TestPixbufCtx*) context;
+    int width, height;
+    int requested_width, requested_height;
+    g_autoptr(GdkPixbuf) pixbuf;
+
+
+    width = 1;
+    height = 1;
+    requested_width = width;
+    requested_height = height;
+
+    if (tpc->size_func) {
+        (*tpc->size_func)(&requested_width, &requested_height, tpc->user_data);
+    }
+
+    pixbuf = gdk_pixbuf_new_from_xpm_data(xpm);
+
+    if (tpc->prepare_func) {
+        (*tpc->prepare_func)(pixbuf, NULL, tpc->user_data);
+    }
+
+    if (tpc->update_func != NULL) {
+        (*tpc->update_func)(pixbuf, 0, 0, gdk_pixbuf_get_width(pixbuf), gdk_pixbuf_get_height(pixbuf), tpc->user_data);
+    }
+
+    g_clear_object(&pixbuf);
+    g_free(tpc);
+
+    return TRUE;
+}
+
+
+static gboolean load_increment(gpointer context, const guchar* buf, guint size, GError** error) {
+    return TRUE;
+}
+
+
+void fill_vtable(GdkPixbufModule* module) {
+    module->begin_load = begin_load;
+    module->stop_load = stop_load;
+    module->load_increment = load_increment;
+}
+
+
+void fill_info(GdkPixbufFormat* info) {
+    static GdkPixbufModulePattern signature[] = {
+        {"GIF8", NULL, 100},
+        {NULL, NULL, 0}
+    };
+
+    static gchar* mime_types[] = {
+        "image/gif",
+        NULL
+    };
+
+    static gchar* extensions[] = {
+        "gif",
+        NULL
+    };
+
+    info->name = "test";
+    info->signature = signature;
+    info->domain = NULL;
+    info->description = "Loader for testing priority of loaders";
+    info->mime_types = mime_types;
+    info->extensions = extensions;
+    info->flags = GDK_PIXBUF_FORMAT_THREADSAFE;
+    info->disabled = FALSE;
+    info->license = "MIT";
+}
\ No newline at end of file
diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/meson.build b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/meson.build
new file mode 100644
index 000000000000..d4ff6ebbf14f
--- /dev/null
+++ b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/meson.build
@@ -0,0 +1,11 @@
+project('gdk-pixbuf-test-loader', 'c')
+
+gdk_pixbuf = dependency('gdk-pixbuf-2.0')
+outputColor = get_option('outputColor')
+
+shared_library('test_loader',
+  sources: ['loader.c'],
+  dependencies: [gdk_pixbuf],
+  install: true,
+  c_args: ['-DPIXBUF_COLOR="' + outputColor + '"']
+)
\ No newline at end of file
diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/meson_options.txt b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/meson_options.txt
new file mode 100644
index 000000000000..6d0d68a7d079
--- /dev/null
+++ b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/test-loader/meson_options.txt
@@ -0,0 +1 @@
+option('outputColor', type:'string')
\ No newline at end of file
