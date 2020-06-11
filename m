From: "1010" <1010@alsejk.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mat2: refactor default.nix and migrate to misc
Date: Thu, 11 Jun 2020 22:01:33 +0000
Message-ID: <90160.patch.dac5c7b152e0@nixpkgs.nixlore.dev>
In-Reply-To: <90160@nixpkgs.nixlore.dev>
References: <90160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90160/commits/dac5c7b152e0f502dfe4f744bd12c899c951c09f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mat2/default.nix | 48 ----------------------------
 pkgs/tools/misc/mat2/default.nix     | 48 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 +-
 3 files changed, 49 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/tools/graphics/mat2/default.nix
 create mode 100644 pkgs/tools/misc/mat2/default.nix

diff --git a/pkgs/tools/graphics/mat2/default.nix b/pkgs/tools/graphics/mat2/default.nix
deleted file mode 100644
index a7550d467892..000000000000
--- a/pkgs/tools/graphics/mat2/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ stdenv
-, poppler_gi
-, gdk-pixbuf
-, librsvg
-, ffmpeg
-, exiftool
-, python3
-, gobject-introspection
-, wrapGAppsHook
-}:
-
-let
-  inherit (python3.pkgs) mutagen pygobject3 pycairo buildPythonApplication fetchPypi;
-in buildPythonApplication rec {
-  pname = "mat2";
-  version = "0.11.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "beb99965eb41ebe022b6abed941aa0d23882e26b4b4b48f94295911a637f90ff";
-  };
-
-  # avoids AttributeError: module 'libmat2.archive' has no attribute 'ZipParser'
-  doCheck = false;
-
-  nativeBuildInputs = [ wrapGAppsHook ];
-  propagatedBuildInputs = [
-    mutagen
-    pycairo
-    pygobject3
-    librsvg
-    ffmpeg
-    exiftool
-    gobject-introspection
-    poppler_gi
-    gdk-pixbuf
-  ];
-
-  meta = {
-    description = "metadata removal tool supporting a wide range of commonly used file formats";
-    homepage = "https://0xacab.org/jvoisin/mat2";
-    license = stdenv.lib.licenses.gpl3;
-    platforms = python3.meta.platforms;
-    maintainers = with stdenv.lib.maintainers; [ Dallos ];
-  };
-}
-
-
diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
new file mode 100644
index 000000000000..b21bc57b036a
--- /dev/null
+++ b/pkgs/tools/misc/mat2/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, poppler_gi
+, gdk-pixbuf
+, librsvg
+, ffmpeg
+, exiftool
+, python3
+, gobject-introspection
+, wrapGAppsHook
+}:
+
+let
+  inherit (python3.pkgs) mutagen pygobject3 pycairo buildPythonApplication fetchPypi;
+in buildPythonApplication rec {
+  pname = "mat2";
+  version = "0.11.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "beb99965eb41ebe022b6abed941aa0d23882e26b4b4b48f94295911a637f90ff";
+  };
+
+  # avoids AttributeError: module 'libmat2.archive' has no attribute 'ZipParser'
+  doCheck = false;
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+  propagatedBuildInputs = [
+    mutagen
+    pycairo
+    pygobject3
+    librsvg
+    ffmpeg
+    exiftool
+    gobject-introspection
+    poppler_gi
+    gdk-pixbuf
+  ];
+
+  meta = with lib; {
+    description = "metadata removal tool supporting a wide range of commonly used file formats";
+    homepage = "https://0xacab.org/jvoisin/mat2";
+    license = licenses.gpl3;
+    platforms = python3.meta.platforms;
+    maintainers = with maintainers; [ Dallos ];
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdc34838cf1e..9a3a69da0685 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3123,7 +3123,7 @@ in
 
   magic-vlsi = callPackage ../applications/science/electronics/magic-vlsi { };
 
-  mat2 = callPackage ../tools/graphics/mat2 {};
+  mat2 = callPackage ../tools/misc/mat2 {};
 
   mcrcon = callPackage ../tools/networking/mcrcon {};
 
