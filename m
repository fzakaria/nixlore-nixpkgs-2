From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] gnome-feeds: 0.16.2 -> 2.0.1
Date: Sun, 19 Feb 2023 01:54:41 +0000
Message-ID: <217060.patch.e1646f61a12d@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060/commits/e1646f61a12df614cf6bea7cc45fbbce4dfe6731
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/gnome-feeds/default.nix       | 30 +++++------
 .../feedreaders/gnome-feeds/listparser.nix    | 31 -----------
 .../python-modules/syndom/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 70 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/networking/feedreaders/gnome-feeds/listparser.nix
 create mode 100644 pkgs/development/python-modules/syndom/default.nix

diff --git a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
index 7563e8c22d78..4461a744462c 100644
--- a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
+++ b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitLab
 
 , appstream
+, blueprint-compiler
 , gobject-introspection
 , meson
 , ninja
@@ -12,30 +13,32 @@
 
 , glib
 , glib-networking
-, gtk3
+, gtk4
 , libhandy
-, listparser ? callPackage ./listparser.nix { }
+, libadwaita
 , webkitgtk
+, webkitgtk_5_0
 , python3
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gnome-feeds";
-  version = "0.16.2";
+  version = "2.0.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "gfeeds";
     rev = version;
-    sha256 = "sha256-66dwVR9owg050aHCHJek7jYnT+/yyCKo4AaUE0hCqBA=";
+    sha256 = "sha256-qKSgqYt9aIg62VVD7WeW/Pid/7M4fKlCyZIo1cijCi8=";
   };
 
   format = "other";
 
   nativeBuildInputs = [
-    appstream
+    # appstream
     glib # for glib-compile-schemas
+    blueprint-compiler
     gobject-introspection
     meson
     ninja
@@ -44,24 +47,23 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   buildInputs = [
+    gtk4
+    libadwaita
     glib
     glib-networking
-    gtk3
-    libhandy
-    webkitgtk
+    webkitgtk_5_0
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
     beautifulsoup4
     python-dateutil
-    feedparser
-    html5lib
-    listparser
-    lxml
+    humanize
+    python-magic
     pillow
     pygments
     pygobject3
     readability-lxml
+    syndom
     pytz
     requests
   ];
@@ -72,10 +74,6 @@ python3.pkgs.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  passthru = {
-    inherit listparser;
-  };
-
   meta = with lib; {
     description = "An RSS/Atom feed reader for GNOME";
     homepage = "https://gitlab.gnome.org/World/gfeeds";
diff --git a/pkgs/applications/networking/feedreaders/gnome-feeds/listparser.nix b/pkgs/applications/networking/feedreaders/gnome-feeds/listparser.nix
deleted file mode 100644
index c67df416c5c6..000000000000
--- a/pkgs/applications/networking/feedreaders/gnome-feeds/listparser.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib
-, python3
-}:
-python3.pkgs.buildPythonPackage rec {
-  pname = "listparser";
-  version = "0.18";
-
-  src = python3.pkgs.fetchPypi {
-    inherit pname version;
-    sha256 = "0hdqs1mmayw1r8yla43hgb4d9y3zqs5483vgf8j9ygczkd2wrq2b";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    requests
-    six
-  ];
-
-  checkPhase = ''
-    ${python3.interpreter} lptest.py
-  '';
-
-  meta = with lib; {
-    description = "A parser for subscription lists";
-    homepage = "https://github.com/kurtmckee/listparser";
-    license = licenses.lgpl3Plus;
-    maintainers = [
-      maintainers.pbogdan
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
new file mode 100644
index 000000000000..2cfeb0b02610
--- /dev/null
+++ b/pkgs/development/python-modules/syndom/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchFromGitLab
+, buildPythonPackage
+, pkg-config
+, glib
+, meson
+, ninja
+, isPy3k
+, pugixml
+, fmt
+, html-tidy
+, pybind11
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "syndom";
+  version = "1.0";
+
+  format = "other";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchFromGitLab {
+    owner = "gabmus";
+    repo = "syndication-domination";
+    rev = version;
+    sha256 = "sha256-IABeXK8fUMSFG8y5c3lZS68TO+Ui3CaOoXJ6HKWaOJ0=";
+  };
+
+  # Python 2.x is not supported.
+  disabled = !isPy3k;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    pugixml
+    fmt
+    html-tidy
+    pybind11
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3911f78be3f3..61529fc9480d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11476,6 +11476,10 @@ self: super: with self; {
 
   syncer = callPackage ../development/python-modules/syncer { };
 
+  syndom = callPackage ../development/python-modules/syndom {
+    inherit (pkgs.buildPackages) meson;
+  };
+
   synergy = callPackage ../development/python-modules/synergy { };
 
   synologydsm-api = callPackage ../development/python-modules/synologydsm-api { };
