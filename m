From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.clock-override: add patch to support gnome 40
Date: Wed, 13 Oct 2021 13:53:55 +0000
Message-ID: <141507.patch.95206ab483a7@nixpkgs.nixlore.dev>
In-Reply-To: <141507@nixpkgs.nixlore.dev>
References: <141507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141507/commits/95206ab483a7ed2c51a62a763fbcfc5b57786c9d
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/clock-override/default.nix     |  5 +-
 .../extensions/clock-override/gnome-40.patch  | 56 +++++++++++++++++++
 2 files changed, 60 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/gnome/extensions/clock-override/gnome-40.patch

diff --git a/pkgs/desktops/gnome/extensions/clock-override/default.nix b/pkgs/desktops/gnome/extensions/clock-override/default.nix
index 1f749574c40c..53971e5e0d93 100644
--- a/pkgs/desktops/gnome/extensions/clock-override/default.nix
+++ b/pkgs/desktops/gnome/extensions/clock-override/default.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
     extensionPortalSlug = "clock-override";
   };
 
+  # with small modifications of https://github.com/stuartlangridge/gnome-shell-clock-override/issues/57#issuecomment-942089876
+  patches = [ ./gnome-40.patch ];
+
   nativeBuildInputs = [ gettext glib ];
 
   buildPhase = ''
@@ -35,6 +38,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ rhoriguchi ];
     homepage = "https://github.com/stuartlangridge/gnome-shell-clock-override";
-    broken = versionOlder gnome.gnome-shell.version "3.18";
+    broken = versionOlder gnome.gnome-shell.version "3.40" && versionOlder gnome.gnome-shell.version "40";
   };
 }
diff --git a/pkgs/desktops/gnome/extensions/clock-override/gnome-40.patch b/pkgs/desktops/gnome/extensions/clock-override/gnome-40.patch
new file mode 100644
index 000000000000..d6db7ea20791
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/clock-override/gnome-40.patch
@@ -0,0 +1,56 @@
+diff --git a/metadata.json b/metadata.json
+index d0e7c0e..4b6195e 100644
+--- a/metadata.json
++++ b/metadata.json
+@@ -5,7 +5,8 @@
+   "settings-schema": "org.gnome.shell.extensions.clock-override", 
+   "shell-version": [
+     "3.18", 
+-    "3.28"
++    "3.28",
++    "40"
+   ], 
+   "url": "https://github.com/stuartlangridge/gnome-shell-clock-override", 
+   "uuid": "clock-override@gnomeshell.kryogenix.org", 
+diff --git a/prefs.js b/prefs.js
+index ea22dc2..ce27e2e 100644
+--- a/prefs.js
++++ b/prefs.js
+@@ -93,18 +93,13 @@ const ClockOverrideSettings = new GObject.Class({
+             /* It would be nicer to use just a Label with a hyperlink in it here, for accessibility
+                reasons, but god alone knows how to remove the underline on a label, thanks to the
+                lack of Gtk CSS examples. And a Button would be ugly. So an EventBox it is for now. */
+-            let eb = new Gtk.EventBox({
+-                hexpand: true,
+-                halign: Gtk.Align.START
+-            });
+             let r = new Gtk.Label({
+-                label: '<tt>' + eg[1] + '</tt>',
++                label: '<a href="#"><tt>' + eg[1] + '</tt></a>',
+                 use_markup: true,
+                 hexpand: true,
+                 halign: Gtk.Align.START
+             });
+-            eb.add(r);
+-            eb.connect("button-press-event", Lang.bind(grid, function(w) {
++            r.connect("activate-link", Lang.bind(grid, function(w) {
+                 this.update_textbox_value(eg[1]);
+                 grid._settings.set_string('override-string', eg[1]);
+                 return true;
+@@ -112,7 +107,7 @@ const ClockOverrideSettings = new GObject.Class({
+             r.get_style_context().add_provider(css, Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION)
+ 
+             grid.attach(l, 0, rownumber, 1, 1);
+-            grid.attach(eb, 1, rownumber, 2, 1);
++            grid.attach(r, 1, rownumber, 2, 1);
+             rownumber += 1;
+         });
+ 
+@@ -136,7 +131,6 @@ const ClockOverrideSettings = new GObject.Class({
+ 
+ function buildPrefsWidget() {
+      let widget = new ClockOverrideSettings();
+-     widget.show_all();
+ 
+      return widget;
+ }
