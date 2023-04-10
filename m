From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.gsconnect: 54 -> 55
Date: Mon, 10 Apr 2023 12:45:45 +0000
Message-ID: <225571.patch.9c814c1d50d7@nixpkgs.nixlore.dev>
In-Reply-To: <225571@nixpkgs.nixlore.dev>
References: <225571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225571/commits/9c814c1d50d731fe9ad5d9944d07f4fea2a21dbd
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/gsconnect/default.nix         |  4 ++--
 .../gnome/extensions/gsconnect/fix-paths.patch     | 14 ++++++++------
 .../gsconnect/installed-tests-path.patch           | 11 +++++++----
 3 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
index 1fd5a51427e0..d4d8f0c3e0b8 100644
--- a/pkgs/desktops/gnome/extensions/gsconnect/default.nix
+++ b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-gsconnect";
-  version = "54";
+  version = "55";
 
   outputs = [ "out" "installedTests" ];
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     owner = "GSConnect";
     repo = "gnome-shell-extension-gsconnect";
     rev = "v${version}";
-    hash = "sha256-Dt5T5luuKpSkoOs6MjOBg/yMm52hRfymKBeRklPWy+M=";
+    hash = "sha256-n6NbNgl+2FOhly/BeR7I6BvPOYe7leAdeAegaqhcGJU=";
   };
 
   patches = [
diff --git a/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch b/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
index d742a0d3bf5a..894f5e0197be 100644
--- a/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
+++ b/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/data/org.gnome.Shell.Extensions.GSConnect.desktop.in b/data/org.gnome.Shell.Extensions.GSConnect.desktop.in
-index ffb23342..b405c73b 100644
+index 3fb887c3..e8cbe1bd 100644
 --- a/data/org.gnome.Shell.Extensions.GSConnect.desktop.in
 +++ b/data/org.gnome.Shell.Extensions.GSConnect.desktop.in
-@@ -1,7 +1,7 @@
+@@ -5,7 +5,7 @@
  [Desktop Entry]
  Type=Application
  Name=GSConnect
@@ -12,10 +12,11 @@ index ffb23342..b405c73b 100644
  NoDisplay=true
  Icon=org.gnome.Shell.Extensions.GSConnect
 diff --git a/src/extension.js b/src/extension.js
-index e7fd971a..8474bb3b 100644
+index 3fae443a..7aa19842 100644
 --- a/src/extension.js
 +++ b/src/extension.js
-@@ -1,5 +1,7 @@
+@@ -4,6 +4,8 @@
+ 
  'use strict';
  
 +'@typelibPath@'.split(':').forEach(path => imports.gi.GIRepository.Repository.prepend_search_path(path));
@@ -24,10 +25,11 @@ index e7fd971a..8474bb3b 100644
  const GObject = imports.gi.GObject;
  const Gtk = imports.gi.Gtk;
 diff --git a/src/prefs.js b/src/prefs.js
-index 922ea60c..2cd62eb5 100644
+index b8860c82..d6292606 100644
 --- a/src/prefs.js
 +++ b/src/prefs.js
-@@ -1,5 +1,7 @@
+@@ -4,6 +4,8 @@
+ 
  'use strict';
  
 +'@typelibPath@'.split(':').forEach(path => imports.gi.GIRepository.Repository.prepend_search_path(path));
diff --git a/pkgs/desktops/gnome/extensions/gsconnect/installed-tests-path.patch b/pkgs/desktops/gnome/extensions/gsconnect/installed-tests-path.patch
index 78e1ad96d74c..ba0460193291 100644
--- a/pkgs/desktops/gnome/extensions/gsconnect/installed-tests-path.patch
+++ b/pkgs/desktops/gnome/extensions/gsconnect/installed-tests-path.patch
@@ -1,8 +1,11 @@
 diff --git a/installed-tests/meson.build b/installed-tests/meson.build
-index c7eff2fb..ef4f6052 100644
+index 5bc38bfd..02404c3a 100644
 --- a/installed-tests/meson.build
 +++ b/installed-tests/meson.build
-@@ -1,5 +1,5 @@
+@@ -2,8 +2,8 @@
+ #
+ # SPDX-License-Identifier: GPL-2.0-or-later
+ 
 -installed_tests_execdir = join_paths(libexecdir, 'installed-tests', meson.project_name())
 -installed_tests_metadir = join_paths(datadir, 'installed-tests', meson.project_name())
 +installed_tests_execdir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', meson.project_name())
@@ -11,10 +14,10 @@ index c7eff2fb..ef4f6052 100644
  installed_tests_srcdir = meson.current_source_dir()
  installed_tests_builddir = meson.current_build_dir()
 diff --git a/meson_options.txt b/meson_options.txt
-index 8912e052..ca6ee5eb 100644
+index 745c541c..b4b602ca 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
-@@ -116,6 +116,13 @@ option(
+@@ -104,6 +104,13 @@ option(
    description: 'Native Messaging Host directory for Mozilla'
  )
  
