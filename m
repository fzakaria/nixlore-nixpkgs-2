From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Fri, 28 Apr 2023 18:14:05 +0000
Message-ID: <217060.c1527924402@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#issuecomment-1527924402
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a try and get this
```diff
diff --git a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
index 7563e8c22d7..90b29cece09 100644
--- a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
+++ b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
@@ -1,9 +1,9 @@
 { lib
-, callPackage
 
 , fetchFromGitLab
 
 , appstream
+, blueprint-compiler
 , gobject-introspection
 , meson
 , ninja
@@ -12,29 +12,29 @@
 
 , glib
 , glib-networking
-, gtk3
-, libhandy
-, listparser ? callPackage ./listparser.nix { }
-, webkitgtk
+, gtk4
+, libadwaita
+, webkitgtk_6_0
 , python3
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gnome-feeds";
-  version = "0.16.2";
+  version = "2.2.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "gfeeds";
     rev = version;
-    sha256 = "sha256-66dwVR9owg050aHCHJek7jYnT+/yyCKo4AaUE0hCqBA=";
+    sha256 = "sha256-XKwRFjz4ocH01mj8KshLGmGxbm/uvDiyYRf65KL0UFw=";
   };
 
   format = "other";
 
   nativeBuildInputs = [
     appstream
+    blueprint-compiler
     glib # for glib-compile-schemas
     gobject-introspection
     meson
@@ -46,22 +46,21 @@ python3.pkgs.buildPythonApplication rec {
   buildInputs = [
     glib
     glib-networking
-    gtk3
-    libhandy
-    webkitgtk
+    gtk4
+    libadwaita
+    webkitgtk_6_0
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
     beautifulsoup4
+    humanize
     python-dateutil
-    feedparser
-    html5lib
-    listparser
-    lxml
+    python-magic
     pillow
     pygments
     pygobject3
     readability-lxml
+    syndom
     pytz
     requests
   ];
@@ -72,10 +71,6 @@ python3.pkgs.buildPythonApplication rec {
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
index c67df416c5c..00000000000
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
diff --git a/pkgs/development/libraries/syndom/default.nix b/pkgs/development/libraries/syndom/default.nix
new file mode 100644
index 00000000000..23d23d911c5
--- /dev/null
+++ b/pkgs/development/libraries/syndom/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, pkg-config
+, meson
+, ninja
+, pugixml
+, fmt
+, html-tidy
+, python3
+}:
+
+stdenv.mkDerivation {
+  pname = "syndom";
+  version = "unstable-2023-03-25";
+  disabled = python3.pkgs.pythonOlder "3.6";
+
+  src = fetchFromGitLab {
+    owner = "gabmus";
+    repo = "syndication-domination";
+    rev = "75920321062d682437f3fb0319dad227d8b18f6c";
+    sha256 = "sha256-fOlE9CsNcmGkVBXaqYHxLDWB8voeRp46+dZYIJIwg7o=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    pugixml
+    fmt
+    html-tidy
+    python3.pkgs.pybind11
+  ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/gabmus/syndication-domination";
+    description = "An RSS/Atom parser";
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2397c4ce5d..b4d11c235b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12432,6 +12432,8 @@ with pkgs;
 
   synapse-admin = callPackage ../tools/admin/synapse-admin { };
 
+  syndom = callPackage ../development/libraries/syndom { };
+
   sl = callPackage ../tools/misc/sl { };
 
   socat = callPackage ../tools/networking/socat { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0910ddca6a3..22268cd64f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11533,6 +11533,10 @@ self: super: with self; {
 
   syncer = callPackage ../development/python-modules/syncer { };
 
+  syndom = toPythonModule (pkgs.syndom.override {
+    python3 = python;
+  });
+
   synergy = callPackage ../development/python-modules/synergy { };
 
   synologydsm-api = callPackage ../development/python-modules/synologydsm-api { };
```
If you don't have time I can take over this PR.
