From: "cwyc" <16950437+cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] updated documentation will squash before merge
Date: Sun, 02 Jan 2022 23:13:17 +0000
Message-ID: <153275.patch.0b5b13b36df4@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275/commits/0b5b13b36df4f580f2c34c965c37f55db1bf3f4c
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/gnome.section.md     |  2 +-
 .../from_md/release-notes/rl-2211.section.xml | 50 +++++++++++++++++++
 .../manual/release-notes/rl-2205.section.md   | 11 ----
 .../manual/release-notes/rl-2211.section.md   | 11 ++++
 4 files changed, 62 insertions(+), 12 deletions(-)

diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
index 73f296737a40..f05ca6dc1a44 100644
--- a/doc/languages-frameworks/gnome.section.md
+++ b/doc/languages-frameworks/gnome.section.md
@@ -38,7 +38,7 @@ GTK applications typically use [GdkPixbuf](https://developer.gnome.org/gdk-pixbu
 
 Each loader package will contain a `lib/gdk-pixbuf-2.0/2.10.0/loaders.cache` file containing information about the available loaders. GdkPixbuf looks for these files in the `GDK_PIXBUF_MODULE_FILE` environment variable. Although upstream GdkPixbuf only supports a single file, in nixpkgs it is patched to accept multiple files, separated by `:`.
 
-[`wrapGAppsHook`](#ssec-gnome-hooks-wrapgappshook) handles setting `GDK_PIXBUF_MODULE_FILE` for GTK apps. If you're manually constructing a wrapper, consider `--prefix`ing the variable rather than overwriting it, so that users can extend your program's capabilities through `services.xserver.gdk-pixbuf.modulePackages`.
+[`wrapGAppsHook`](#ssec-gnome-hooks-wrapgappshook) handles setting `GDK_PIXBUF_MODULE_FILE` for GTK apps. If you're manually constructing a wrapper (`wrapGAppsHook` is preferred), consider `--prefix`ing the variable rather than overwriting it, so that users can extend your program's capabilities through `services.xserver.gdk-pixbuf.modulePackages`.
 
 ### Icons {#ssec-gnome-icons}
 
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 79268b398e60..5cb82edf1ae1 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -31,6 +31,56 @@
           <literal>stdenv.buildPlatform.canExecute stdenv.hostPlatform</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          How <literal>gdk-pixbuf</literal> modules are set has changed.
+        </para>
+        <itemizedlist spacing="compact">
+          <listitem>
+            <para>
+              <literal>gdk-pixbuf</literal> has been patched to accept
+              multiple <literal>loaders.cache</literal> files in
+              <literal>$GDK_PIXBUF_MODULE_FILE</literal>, separated by
+              <literal>:</literal>
+            </para>
+          </listitem>
+          <listitem>
+            <para>
+              Setting modules through <literal>wrapGAppsHook</literal>
+              (preferred method): <literal>wrapGAppsHook</literal> now
+              automatically includes modules from
+              <literal>gdk-pixbuf</literal> and
+              <literal>librsvg</literal>. This is backwards-compatible
+              for most packages. It no longer looks for a module file in
+              <literal>$GDK_PIXBUF_MODULE_FILE</literal> in the build
+              environment, <literal>gdk-pixbuf</literal> no longer sets
+              it when added to <literal>buildInputs</literal>, and you
+              no longer need to add <literal>gdk-pixbuf</literal> or
+              <literal>librsvg</literal> to
+              <literal>buildInputs</literal> unless the program directly
+              depends on it. To include additional gdk-pixbuf modules,
+              set <literal>extraGdkPixbufModules</literal> with an array
+              of packages.
+            </para>
+          </listitem>
+          <listitem>
+            <para>
+              Manually wrapping
+              <literal>$GDK_PIXBUF_MODULE_FILE</literal>: The
+              <literal>librsvg</literal> loaders.cache still contains
+              all of the loaders from <literal>gdk-pixbuf</literal>.
+              This might change in the future, so it is recommended that
+              you explicitly include both. As this change allows users
+              to extend programs with their own loaders, it is
+              recommended that you <literal>--prefix</literal> rather
+              than <literal>--set</literal>
+              <literal>$GDK_PIXBUF_MODULE_FILE</literal> with your
+              values. For example:
+              <literal>makeWrapper ... --prefix GDK_PIXBUF_MODULE_FILE : &quot;${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache:${gdk-pixbuf}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache&quot;</literal>
+            </para>
+          </listitem>
+        </itemizedlist>
+      </listitem>
       <listitem>
         <para>
           PHP now defaults to PHP 8.1, updated from 8.0.
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 54195172fd45..edb3758dd2f1 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -621,17 +621,6 @@ In addition to numerous new and upgraded packages, this release has the followin
   To import that data after to the upgrade, run
   `sudo -u epgstation epgstation run v1migrate /tmp/epgstation.bak`
 
-- How `gdk-pixbuf` modules are set has changed.
-  - `gdk-pixbuf` has been patched to accept multiple `loaders.cache` files in `$GDK_PIXBUF_MODULE_FILE`, separated by `:`
-  - Setting modules through `wrapGAppsHook`: 
-    `wrapGAppsHook` now automatically includes modules from `gdk-pixbuf` and `librsvg`. This is backwards-compatible for most packages.
-    It no longer looks for a module file in `$GDK_PIXBUF_MODULE_FILE` in the build environment, `gdk-pixbuf` no longer sets it when added to `buildInputs`, and you no longer need to add `gdk-pixbuf` or `librsvg` to `buildInputs` unless the program directly depends on it.
-    To include additional gdk-pixbuf modules, set `extraGdkPixbufModules` with an array of packages.
-  - Manually wrapping `$GDK_PIXBUF_MODULE_FILE`:
-    The `librsvg` loaders.cache still contains all of the loaders from `gdk-pixbuf`. This might change in the future, so it is recommended that you explicitly include both.
-    As this change allows users to extend programs with their own loaders, it is recommended that you `--prefix` rather than `--set` `$GDK_PIXBUF_MODULE_FILE` with your values.
-    For example: `makeWrapper ... --prefix GDK_PIXBUF_MODULE_FILE : "${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache:${gdk-pixbuf}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"`
-
 - `switch-to-configuration` (the script that is run when running `nixos-rebuild switch` for example) has been reworked
     * The interface that allows activation scripts to restart units has been streamlined. Restarting and reloading is now done by a single file `/run/nixos/activation-restart-list` that honors `restartIfChanged` and `reloadIfChanged` of the units.
         * Preferring to reload instead of restarting can still be achieved using `/run/nixos/activation-reload-list`.
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 7d2eacce57fe..1deb01105c95 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -17,6 +17,17 @@ In addition to numerous new and upgraded packages, this release has the followin
   built for `stdenv.hostPlatform` (i.e. produced by `stdenv.cc`) by evaluating
   `stdenv.buildPlatform.canExecute stdenv.hostPlatform`.
 
+- How `gdk-pixbuf` modules are set has changed.
+  - `gdk-pixbuf` has been patched to accept multiple `loaders.cache` files in `$GDK_PIXBUF_MODULE_FILE`, separated by `:`
+  - Setting modules through `wrapGAppsHook` (preferred method):
+    `wrapGAppsHook` now automatically includes modules from `gdk-pixbuf` and `librsvg`. This is backwards-compatible for most packages.
+    It no longer looks for a module file in `$GDK_PIXBUF_MODULE_FILE` in the build environment, `gdk-pixbuf` no longer sets it when added to `buildInputs`, and you no longer need to add `gdk-pixbuf` or `librsvg` to `buildInputs` unless the program directly depends on it.
+    To include additional gdk-pixbuf modules, set `extraGdkPixbufModules` with an array of packages.
+  - Manually wrapping `$GDK_PIXBUF_MODULE_FILE`:
+    The `librsvg` loaders.cache still contains all of the loaders from `gdk-pixbuf`. This might change in the future, so it is recommended that you explicitly include both.
+    As this change allows users to extend programs with their own loaders, it is recommended that you `--prefix` rather than `--set` `$GDK_PIXBUF_MODULE_FILE` with your values.
+    For example: `makeWrapper ... --prefix GDK_PIXBUF_MODULE_FILE : "${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache:${gdk-pixbuf}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"`
+
 - PHP now defaults to PHP 8.1, updated from 8.0.
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
