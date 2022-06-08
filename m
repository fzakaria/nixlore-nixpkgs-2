From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] polychromatic: init at unstable-2020-03-10
Date: Wed, 08 Jun 2022 17:51:58 +0000
Message-ID: <176932.patch.264bdef6741e@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/264bdef6741e96bc77d45311cb3947b8c3af2a83
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use dev-1.0.0 branch
---
 .../misc/polychromatic/default.nix            | 88 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/applications/misc/polychromatic/default.nix

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
new file mode 100644
index 000000000000..a91d958e3212
--- /dev/null
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -0,0 +1,88 @@
+{ stdenv
+, fetchFromGitHub
+, bash
+, cairo
+, glib
+, gnome3
+, gobject-introspection
+, gstreamer
+, gtk3
+, libcanberra-gtk3
+, pkgconfig
+, wrapGAppsHook
+, setproctitle
+, distro
+, pygobject3
+, buildPythonApplication
+, openrazer
+, openrazer-daemon
+, requests
+, hicolor-icon-theme
+, gdk-pixbuf
+, imagemagick
+, desktop-file-utils
+, webkit
+, ninja
+, meson
+, sass
+, sassc
+, ibus
+}:
+
+  buildPythonApplication rec {
+    name = "polychromatic-${version}";
+    version = "unstable-2020-03-10";
+
+    format = "other";
+
+    src = fetchFromGitHub {
+      owner = "polychromatic";
+      repo = "polychromatic";
+      rev = "5ca66b65c6d739e20c973b76a74054476e9c8cce";
+      sha256 = "1xvdpf7h148jgf0q7bh6fhzgvwxdfx2kav7w3kj1x9sxpkza72a1";
+    };
+
+    pathsToLink = [ "/bin" "/etc" "/lib" "/share" ];
+
+    buildInputs = [
+      cairo
+      hicolor-icon-theme
+    ];
+
+    propagatedBuildInputs = [
+      setproctitle
+      openrazer
+      openrazer-daemon
+      requests
+      ibus
+    ];
+
+    nativePropagatedBuildInputs = [
+      gobject-introspection
+      gtk3
+      gdk-pixbuf
+      imagemagick
+    ];
+
+    nativeBuildInputs = [
+      desktop-file-utils
+      gobject-introspection
+      wrapGAppsHook
+      webkit
+      gnome3.librsvg
+      sass
+      sassc
+      ninja
+      meson
+    ];
+
+  postInstall = ''
+    patchShebangsAuto $out/lib/python3.7/site-packages/polychromatic
+    install -Dm755 $src/polychromatic-cli $out/bin
+    for file in $(find $out/lib/python3.7/site-packages/polychromatic -type f \( -name \*.py\* \) ); do
+      substituteInPlace $file --replace /usr/share $out/share
+      substituteInPlace $file --replace /usr/bin $out/bin
+      substituteInPlace $file --replace /usr/lib $out/lib
+    done
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72a7e29afb85..9147ca86a6c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24729,6 +24729,10 @@ with pkgs;
 
   poly = callPackage ../data/fonts/poly { };
 
+  polychromatic = callPackage ../applications/misc/polychromatic {
+    inherit (python3Packages) buildPythonApplication distro openrazer pygobject3 requests setproctitle;
+  };
+
   polytopes_db = callPackage ../data/misc/polytopes_db { };
 
   pop-gtk-theme = callPackage ../data/themes/pop-gtk { };
