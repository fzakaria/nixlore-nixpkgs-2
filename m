From: "remunds" <raban.emunds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] this one does not work
Date: Wed, 18 Nov 2020 12:56:48 +0000
Message-ID: <104160.patch.e210e98ff16b@nixpkgs.nixlore.dev>
In-Reply-To: <104160@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160/commits/e210e98ff16be03e2f4bc3830c4ce55c331f55a3
X-GitHub-Login: remunds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/pop-os-shell/default.nix       | 17 ++++-
 .../extensions/pop-os-shell/fix-gjs.patch     | 67 +++++++++++++++++++
 2 files changed, 82 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch

diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
index 5c98f3b66db0..e763fe3cc9d6 100644
--- a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, nodePackages, glib }:
+{ stdenv, fetchFromGitHub, nodePackages, glib, substituteAll, gjs }:
 
 stdenv.mkDerivation rec {
   pname = "pop-os-shell";
@@ -7,14 +7,27 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "shell";
-    rev =  version;
+    rev = version;
     sha256 = "sha256-KOp/0R7P/iH52njr7JPDKd4fAoN88d/pfou2gWy5QPk=";
   };
 
   nativeBuildInputs = [ glib nodePackages.typescript ];
 
+  patches = [
+    (substituteAll {
+      src = ./fix-gjs.patch;
+      inherit gjs;
+    })
+  ];
+
   makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions PLUGIN_BASE=$(out)/share/pop-shell/launcher" ];
 
+  postInstall = ''
+    chmod +x $out/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/main.js
+    chmod +x $out/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js
+    echo "heeeelo"
+  '';
+
   meta = with stdenv.lib; {
     description = "Keyboard-driven layer for GNOME Shell";
     license = licenses.gpl3Only;
diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch b/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
new file mode 100644
index 000000000000..31e3f6989b56
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
@@ -0,0 +1,67 @@
+diff --git a/src/color_dialog/src/main.ts b/src/color_dialog/src/main.ts
+index 5625321..5aa808e 100644
+--- a/src/color_dialog/src/main.ts
++++ b/src/color_dialog/src/main.ts
+@@ -1,4 +1,4 @@
+-#!/usr/bin/gjs
++#!/usr/bin/env gjs
+ 
+ imports.gi.versions.Gtk = '3.0';
+ 
+@@ -90,4 +90,4 @@ Gtk.init(null);
+ let dialog = launch_color_dialog();
+ dialog.activate_focus();
+ 
+-Gtk.main();
+\ No newline at end of file
++Gtk.main();
+diff --git a/src/extension.ts b/src/extension.ts
+index 4fb3c27..6b1fd4f 100644
+--- a/src/extension.ts
++++ b/src/extension.ts
+@@ -503,7 +503,7 @@ export class Ext extends Ecs.System<ExtEvent> {
+     exception_dialog() {
+         let path = Me.dir.get_path() + "/floating_exceptions/main.js";
+ 
+-        utils.async_process(["gjs", path], null, null)
++        utils.async_process(["exec .", path], null, null)
+             .then(output => {
+                 log.debug(`Floating Window Dialog Event: ${output}`)
+                 switch (output.trim()) {
+diff --git a/src/floating_exceptions/src/main.ts b/src/floating_exceptions/src/main.ts
+index 719c29b..8c8748b 100644
+--- a/src/floating_exceptions/src/main.ts
++++ b/src/floating_exceptions/src/main.ts
+@@ -1,4 +1,4 @@
+-#!/usr/bin/gjs
++#!/usr/bin/env gjs
+ 
+ imports.gi.versions.Gtk = '3.0'
+ 
+@@ -327,4 +327,4 @@ function main() {
+     Gtk.main()
+ }
+ 
+-main()
+\ No newline at end of file
++main()
+diff --git a/src/panel_settings.ts b/src/panel_settings.ts
+index 9ee9c68..8edea9f 100644
+--- a/src/panel_settings.ts
++++ b/src/panel_settings.ts
+@@ -323,7 +323,7 @@ function color_selector(ext: Ext, menu: any) {
+     color_selector_item.add_child(color_button);
+     color_button.connect('button-press-event', () => {
+         let path = Me.dir.get_path() + "/color_dialog/main.js";
+-        let resp = GLib.spawn_command_line_async(`gjs ${path}`);
++        let resp = GLib.spawn_command_line_async(`exec .${path}`);
+         if (!resp) {
+ 
+             return null;
+@@ -338,4 +338,4 @@ function color_selector(ext: Ext, menu: any) {
+     });
+ 
+     return color_selector_item;
+-}
+\ No newline at end of file
++}
