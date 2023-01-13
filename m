From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.photocollage: init at 1.4.5
Date: Fri, 13 Jan 2023 18:46:59 +0000
Message-ID: <210567.patch.85136c2586ee@nixpkgs.nixlore.dev>
In-Reply-To: <210567@nixpkgs.nixlore.dev>
References: <210567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210567/commits/85136c2586ee133d6596283c58db7a68426ef20f
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <git@xaviermaso.com>
---
 .../graphics/photocollage/default.nix         | 47 +++++++++++++++++++
 .../graphics/photocollage/import_gi.patch     | 14 ++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/graphics/photocollage/default.nix
 create mode 100644 pkgs/applications/graphics/photocollage/import_gi.patch

diff --git a/pkgs/applications/graphics/photocollage/default.nix b/pkgs/applications/graphics/photocollage/default.nix
new file mode 100644
index 000000000000..fbeea8a8d700
--- /dev/null
+++ b/pkgs/applications/graphics/photocollage/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, pkgs
+, python
+, wrapGAppsHook
+}:
+
+with python.pkgs;
+
+buildPythonApplication rec {
+  pname = "photocollage";
+  version = "1.4.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-1YbPQJ63Ko0I8EPE3RPmV84q0D0S21vmZ0u7h1QFX5A=";
+  };
+
+  nativeBuildInputs = [
+    pkgs.gobject-introspection
+    wrapGAppsHook
+  ];
+
+  propagatedBuildInputs = [
+    pkgs.gdk-pixbuf
+    pkgs.gettext
+    pkgs.gtk3
+
+    pillow
+    pycairo
+    pygobject3
+  ];
+
+  patches = [
+    ./import_gi.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py --replace "\"msgfmt\"" "\"${pkgs.gettext}/bin/msgfmt\""
+  '';
+
+  meta = with lib; {
+    description = "Create photo collage posters";
+    homepage = "https://github.com/adrienverge/PhotoCollage";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ pamplemousse ];
+  };
+}
diff --git a/pkgs/applications/graphics/photocollage/import_gi.patch b/pkgs/applications/graphics/photocollage/import_gi.patch
new file mode 100644
index 000000000000..e12d53fab199
--- /dev/null
+++ b/pkgs/applications/graphics/photocollage/import_gi.patch
@@ -0,0 +1,14 @@
+diff --git a/photocollage/artwork.py b/photocollage/artwork.py
+index 493f179..cf8f69b 100644
+--- a/photocollage/artwork.py
++++ b/photocollage/artwork.py
+@@ -18,6 +18,9 @@ import base64
+ from io import BytesIO
+ 
+ import cairo
++
++import gi
++gi.require_version('GdkPixbuf', '2.0')
+ from gi.repository import GdkPixbuf
+ 
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f33f49a051fc..cffb18601948 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16140,6 +16140,9 @@ with pkgs;
 
   pachyderm = callPackage ../applications/networking/cluster/pachyderm { };
 
+  photocollage = callPackage ../applications/graphics/photocollage {
+    python = python3;
+  };
 
   # PHP interpreters, packages and extensions.
   #
