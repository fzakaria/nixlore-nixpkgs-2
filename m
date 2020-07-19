From: "Nicolas Berbiche" <nicolas@normie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sgtk-menu: init at 1.4.1
Date: Sun, 19 Jul 2020 03:16:02 +0000
Message-ID: <93456.patch.ecd847ece848@nixpkgs.nixlore.dev>
In-Reply-To: <93456@nixpkgs.nixlore.dev>
References: <93456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93456/commits/ecd847ece848fc9eb4e23fe2e725ef25b003fa12
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sgtk-menu/default.nix | 36 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/misc/sgtk-menu/default.nix

diff --git a/pkgs/applications/misc/sgtk-menu/default.nix b/pkgs/applications/misc/sgtk-menu/default.nix
new file mode 100644
index 000000000000..203cab0dcd70
--- /dev/null
+++ b/pkgs/applications/misc/sgtk-menu/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, buildPythonApplication, wrapGAppsHook
+, gobject-introspection, gtk3, gdk-pixbuf, librsvg, glib
+, setuptools, pango, pygobject3, pycairo
+}:
+
+buildPythonApplication rec {
+  pname = "sgtk-menu";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "nwg-piotr";
+    repo = "sgtk-menu";
+    rev = "v${version}";
+    sha256 = "1b5bp0ln493c8y63hx0dywjbv4k7z2qgdiy89c99mxdpznb0g3bd";
+  };
+
+  # Tests read files in $HOME/.config
+  doCheck = false;
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+
+  buildInputs = [ gtk3 gobject-introspection librsvg gdk-pixbuf glib ];
+
+  propagatedBuildInputs = [ setuptools pygobject3 pycairo ];
+
+  # Required for librsvg & gdk-pixbuf to work
+  strictDeps = false;
+
+  meta = with stdenv.lib; {
+    description = "A themeable, searchable, gtk3-based system launcher.";
+    homepage = "https://github.com/nwg-piotr/sgtk-menu";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ berbiche ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57004afa7bd4..34bfd06efd26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20460,6 +20460,8 @@ in
   swaylock = callPackage ../applications/window-managers/sway/lock.nix { };
   sway-contrib = recurseIntoAttrs (callPackages ../applications/window-managers/sway/contrib.nix { });
 
+  sgtk-menu = python3Packages.callPackage ../applications/misc/sgtk-menu { };
+
   swaylock-fancy = callPackage ../applications/window-managers/sway/lock-fancy.nix { };
 
   swaylock-effects = callPackage ../applications/window-managers/sway/lock-effects.nix { };
