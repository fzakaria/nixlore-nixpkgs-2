From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-frog: 1.3.0 -> 1.4.1
Date: Tue, 22 Aug 2023 02:50:04 +0000
Message-ID: <250656.patch.cad7eda376f2@nixpkgs.nixlore.dev>
In-Reply-To: <250656@nixpkgs.nixlore.dev>
References: <250656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250656/commits/cad7eda376f21f2ddaf6c7827735661d507a42ad
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnome-frog/default.nix     |  7 +++++--
 .../update-compatible-with-non-flatpak-env.patch  | 15 +++++----------
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/gnome-frog/default.nix b/pkgs/applications/misc/gnome-frog/default.nix
index de12d97512872..75c634bab1c39 100644
--- a/pkgs/applications/misc/gnome-frog/default.nix
+++ b/pkgs/applications/misc/gnome-frog/default.nix
@@ -9,6 +9,7 @@
 , pkg-config
 , appstream-glib
 , desktop-file-utils
+, blueprint-compiler
 , glib
 , gobject-introspection
 , libnotify
@@ -22,13 +23,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gnome-frog";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "TenderOwl";
     repo = "Frog";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-ErDHrdD9UZxOIGwgN5eakY6vhNvE6D9SoRYXZhzmYX4=";
+    sha256 = "sha256-ZHBnPf3t5ohS7ChJiBntqx5F1nMHb28/ZOKhTQJjQH4=";
   };
 
   format = "other";
@@ -52,6 +53,7 @@ python3Packages.buildPythonApplication rec {
     glib
     wrapGAppsHook4
     gobject-introspection
+    blueprint-compiler
   ];
 
   buildInputs = [
@@ -68,6 +70,7 @@ python3Packages.buildPythonApplication rec {
     pillow
     pytesseract
     pyzbar
+    gtts
   ];
 
   # This is to prevent double-wrapping the package. We'll let
diff --git a/pkgs/applications/misc/gnome-frog/update-compatible-with-non-flatpak-env.patch b/pkgs/applications/misc/gnome-frog/update-compatible-with-non-flatpak-env.patch
index aac9b4f76fd24..38d3ecaad291e 100644
--- a/pkgs/applications/misc/gnome-frog/update-compatible-with-non-flatpak-env.patch
+++ b/pkgs/applications/misc/gnome-frog/update-compatible-with-non-flatpak-env.patch
@@ -1,28 +1,23 @@
 diff --git a/frog/config.py b/frog/config.py
-index 9837755..b73e4e3 100644
+index 1c7e6ac..907d01e 100644
 --- a/frog/config.py
 +++ b/frog/config.py
-@@ -30,10 +30,14 @@ import os
+@@ -31,6 +31,10 @@ import os
  APP_ID = "com.github.tenderowl.frog"
  RESOURCE_PREFIX = "/com/github/tenderowl/frog"
  
 +# This is based from the XDG Base Directory specification.
 +if not os.getenv('XDG_DATA_HOME'):
-+    os.environ['XDG_DATA_HOME'] = os.path.expanduser("~/.local/share")
++    os.environ['XDG_DATA_HOME'] = os.path.expanduser('~/.local/share')
 +
  if not os.path.exists(os.path.join(os.environ['XDG_DATA_HOME'], 'tessdata')):
      os.mkdir(os.path.join(os.environ['XDG_DATA_HOME'], 'tessdata'))
  
- tessdata_url = "https://github.com/tesseract-ocr/tessdata/raw/main/"
- tessdata_best_url = "https://github.com/tesseract-ocr/tessdata_best/raw/main/"
- tessdata_dir = os.path.join(os.environ['XDG_DATA_HOME'], 'tessdata')
--tessdata_config = f'--tessdata-dir {tessdata_dir} –psm 6'
-+tessdata_config = f'–-psm 6 --tessdata-dir {tessdata_dir}'
 diff --git a/frog/language_manager.py b/frog/language_manager.py
-index 5752be6..4f6a908 100644
+index f9b6303..aef8ea5 100644
 --- a/frog/language_manager.py
 +++ b/frog/language_manager.py
-@@ -156,7 +156,7 @@ class LanguageManager(GObject.GObject):
+@@ -191,7 +191,7 @@ class LanguageManager(GObject.GObject):
              os.mkdir(tessdata_dir)
  
          dest_path = os.path.join(tessdata_dir, 'eng.traineddata')
