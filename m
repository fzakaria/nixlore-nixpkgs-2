From: "WebOfNakedFancies" <akubi@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add easystroke to available packages
Date: Mon, 28 Jun 2021 14:50:08 +0000
Message-ID: <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
In-Reply-To: <128513@nixpkgs.nixlore.dev>
References: <128513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128513/commits/868b3d05b113d4b140be3ec446bf9577b800adc1
X-GitHub-Login: aki-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/easystroke/abs.patch   | 10 ++++++
 .../misc/easystroke/add-toggle-option.patch   | 21 +++++++++++++
 pkgs/applications/misc/easystroke/default.nix | 31 +++++++++++++++++++
 .../dont-ignore-xshape-when-saving.patch      | 14 +++++++++
 pkgs/applications/misc/easystroke/sigc.patch  | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 6 files changed, 109 insertions(+)
 create mode 100644 pkgs/applications/misc/easystroke/abs.patch
 create mode 100644 pkgs/applications/misc/easystroke/add-toggle-option.patch
 create mode 100644 pkgs/applications/misc/easystroke/default.nix
 create mode 100644 pkgs/applications/misc/easystroke/dont-ignore-xshape-when-saving.patch
 create mode 100644 pkgs/applications/misc/easystroke/sigc.patch

diff --git a/pkgs/applications/misc/easystroke/abs.patch b/pkgs/applications/misc/easystroke/abs.patch
new file mode 100644
index 000000000000..7bf4e6d00f62
--- /dev/null
+++ b/pkgs/applications/misc/easystroke/abs.patch
@@ -0,0 +1,10 @@
+--- easystroke.orig/handler.cc	2017-06-10 18:29:45.785935113 +0200
++++ easystroke/handler.cc	2017-06-10 18:34:59.931032754 +0200
+@@ -533,7 +533,6 @@
+ 	virtual Grabber::State grab_mode() { return parent->grab_mode(); }
+ };
+ 
+-static inline float abs(float x) { return x > 0 ? x : -x; }
+ 
+ class AbstractScrollHandler : public Handler {
+ 	bool have_x, have_y;
diff --git a/pkgs/applications/misc/easystroke/add-toggle-option.patch b/pkgs/applications/misc/easystroke/add-toggle-option.patch
new file mode 100644
index 000000000000..e8b8dfac540c
--- /dev/null
+++ b/pkgs/applications/misc/easystroke/add-toggle-option.patch
@@ -0,0 +1,21 @@
+Add option to toggle easystroke on/off.
+diff -Naur a/main.cc b/main.cc
+--- a/main.cc	2013-03-27 16:52:38.000000000 +0100
++++ b/main.cc	2015-05-10 17:31:00.223132604 +0200
+@@ -315,6 +315,8 @@
+ 			disabled.set(true);
+ 		} else if (!strcmp(arg[i], "enable")) {
+ 			disabled.set(false);
++		} else if (!strcmp(arg[i], "toggle")) {
++			disabled.set(!disabled.get());
+ 		} else if (!strcmp(arg[i], "about")) {
+ 			win->show_about();
+ 		} else if (!strcmp(arg[i], "quit")) {
+@@ -428,6 +430,7 @@
+ 	printf("  hide                   Hide configuration window\n");
+ 	printf("  disable                Disable easystroke\n");
+ 	printf("  enable                 Enable easystroke\n");
++	printf("  toggle                 Toggle easystroke\n");
+ 	printf("  about                  Show about dialog\n");
+ 	printf("  quit                   Quit easystroke\n");
+ 	printf("\n");
diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
new file mode 100644
index 000000000000..d27f6f8ba6f4
--- /dev/null
+++ b/pkgs/applications/misc/easystroke/default.nix
@@ -0,0 +1,31 @@
+# based on easystroke-git from Arch AUR
+# as found on https://github.com/teu5us/easystroke-nix
+
+{ pkgs, ... }:
+
+with pkgs;
+
+stdenv.mkDerivation rec {
+  name = "easystroke";
+  version = "patched-2018-12-05";
+  src = fetchTarball {
+    url = "https://github.com/thjaeger/easystroke/archive/refs/tags/0.6.0.tar.gz";
+    sha256 = "0kgzmwxqgbq3cgp2rvj09j9rk6h7ynbibim4mins3wzalgwy68dv";
+  };
+  nativeBuildInputs = [ gnutar bzip2 gnumake boost.dev gtkmm3.dev dbus-glib.dev pkg-config git xorg.xorgserver.dev ];
+  buildInputs = [ boost gtkmm3 xorg.libXtst intltool dbus-glib xorg.xorgserver ];
+  buildPhase = ''
+    # cd $src/easystroke
+    make
+  '';
+  patches = [
+    ./sigc.patch
+    ./dont-ignore-xshape-when-saving.patch
+    ./add-toggle-option.patch
+    ./abs.patch
+  ];
+  installPhase = ''
+    mkdir -p $out
+    make install PREFIX="$out"
+  '';
+}
diff --git a/pkgs/applications/misc/easystroke/dont-ignore-xshape-when-saving.patch b/pkgs/applications/misc/easystroke/dont-ignore-xshape-when-saving.patch
new file mode 100644
index 000000000000..1b49924bfed6
--- /dev/null
+++ b/pkgs/applications/misc/easystroke/dont-ignore-xshape-when-saving.patch
@@ -0,0 +1,14 @@
+DOn't ignore xshape setting when saving.
+diff -Naur a/prefdb.cc b/prefdb.cc
+--- a/prefdb.cc	2015-11-04 19:56:49.354441037 +0100
++++ b/prefdb.cc	2015-11-04 20:00:26.609473508 +0100
+@@ -72,8 +72,6 @@
+ 		ar & help;
+ 	}
+ 	ar & trace.unsafe_ref();
+-	if (trace.get() == TraceShape)
+-		trace.unsafe_ref() = TraceDefault;
+ 	if (version < 3) {
+ 		int delay;
+ 		ar & delay;
+
diff --git a/pkgs/applications/misc/easystroke/sigc.patch b/pkgs/applications/misc/easystroke/sigc.patch
new file mode 100644
index 000000000000..c1b3b70d0a99
--- /dev/null
+++ b/pkgs/applications/misc/easystroke/sigc.patch
@@ -0,0 +1,31 @@
+Fix build with libsigc++ 2.4+ (group was removed).
+diff -Naur a/actions.cc b/actions.cc
+--- a/actions.cc	2015-11-04 19:56:49.351107678 +0100
++++ b/actions.cc	2015-11-04 19:57:07.161246969 +0100
+@@ -51,10 +51,8 @@
+ 	context->set_icon(pb, pb->get_width(), pb->get_height());
+ }
+ 
+-bool negate(bool b) { return !b; }
+-
+ TreeViewMulti::TreeViewMulti() : Gtk::TreeView(), pending(false) {
+-	get_selection()->set_select_function(sigc::group(&negate, sigc::ref(pending)));
++    get_selection()->set_select_function(sigc::mem_fun(*this, &TreeViewMulti::negate_pending));
+ }
+ 
+ enum Type { COMMAND, KEY, TEXT, SCROLL, IGNORE, BUTTON, MISC };
+diff -Naur a/actions.h b/actions.h
+--- a/actions.h	2015-11-04 19:56:49.351107678 +0100
++++ b/actions.h	2015-11-04 19:57:07.161246969 +0100
+@@ -30,6 +30,11 @@
+ 	virtual void on_drag_begin(const Glib::RefPtr<Gdk::DragContext> &context);
+ public:
+ 	TreeViewMulti();
++    bool negate_pending(const Glib::RefPtr<Gtk::TreeModel>& model,
++                        const Gtk::TreeModel::Path& path,
++                        bool path_currently_selected) {
++        return !pending;
++    }
+ };
+ 
+ class Actions {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e3d3178ea0b..bf86a6c1ebc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25847,6 +25847,8 @@ in
 
   sndpeek = callPackage ../applications/audio/sndpeek { };
 
+  easystroke = callPackage ../applications/misc/easystroke { };
+
   sxhkd = callPackage ../applications/window-managers/sxhkd { };
 
   mpop = callPackage ../applications/networking/mpop {
