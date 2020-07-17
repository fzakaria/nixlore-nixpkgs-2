From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunflower: init at 2020-07-03-unstable
Date: Fri, 17 Jul 2020 00:03:54 +0000
Message-ID: <93315.patch.67489f066546@nixpkgs.nixlore.dev>
In-Reply-To: <93315@nixpkgs.nixlore.dev>
References: <93315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93315/commits/67489f0665460a610559647a955f41c99629d6ad
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sunflower/default.nix | 68 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/misc/sunflower/default.nix

diff --git a/pkgs/applications/misc/sunflower/default.nix b/pkgs/applications/misc/sunflower/default.nix
new file mode 100644
index 000000000000..5167e368f0be
--- /dev/null
+++ b/pkgs/applications/misc/sunflower/default.nix
@@ -0,0 +1,68 @@
+{ python3
+, lib
+, fetchFromGitHub
+, fetchpatch
+, gtk3
+, glib
+, libnotify
+, vte
+, gvfs
+, gsettings-desktop-schemas
+, gnome3
+, gobject-introspection
+, wrapGAppsHook
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "sunflower";
+  version = "2020-07-16-unstable";
+
+  src = fetchFromGitHub {
+    owner = "MeanEYE";
+    repo = "Sunflower";
+    rev = "841252d0f05c029ef89f52e7547d3630ff20091d";
+    sha256 = "zhyNJsCsX67n38j+/L2Z5sBhjhm4IP9CpX0KYkZt0/Y=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libnotify
+    vte
+    gvfs
+    gsettings-desktop-schemas # for font settings
+    gnome3.libgnome-keyring
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.pygobject3
+    python3.pkgs.chardet
+  ];
+
+  # See https://github.com/NixOS/nixpkgs/issues/56943
+  strictDeps = false;
+
+  # There are no tests.
+  doCheck = false;
+
+  postPatch = ''
+    # Outside of Nix, Python modules are installed under Python’s prefix
+    # or into a virtual environment, that overrides sys.prefix.
+    # https://docs.python.org/3/library/sys.html#sys.prefix
+    # We do neither so we need to override the variable ourselves.
+    echo "import sys; sys.prefix = '${placeholder "out"}'" | cat - sunflower/__init__.py > temp && mv temp sunflower/__init__.py
+  '';
+
+  meta = with lib; {
+    description = "Small and highly customizable twin-panel file manager for Linux with support for plugins";
+    homepage = "https://sunflower-fm.org/";
+    license = licenses.gpl3;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f75b3a41a2e6..2f8530e3d7e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6908,6 +6908,8 @@ in
 
   sundtek = callPackage ../misc/drivers/sundtek { };
 
+  sunflower = callPackage ../applications/misc/sunflower { };
+
   sunxi-tools = callPackage ../development/tools/sunxi-tools { };
 
   sumorobot-manager = python3Packages.callPackage ../applications/science/robotics/sumorobot-manager { };
