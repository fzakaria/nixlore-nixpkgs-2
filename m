From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Apply various suggestions
Date: Wed, 08 Jun 2022 17:52:09 +0000
Message-ID: <176932.patch.30f937ed2ae8@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/30f937ed2ae8b162452de79a85ff17f8b665b834
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `xorg.libxcb` -> `libxcb`: `libxcb` can now be referenced directly
* Move various script patching functions from `postPatch` to
  `preConfigure`
* `nativePropagatedBuildInputs` -> `propagatedNativeBuildInputs`
* Ensure expression is not modified by `nixpkgs-fmt`
---
 pkgs/applications/misc/polychromatic/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index 68f9edf3c076..8d2908f62e28 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -13,7 +13,7 @@
 , sassc
 , ibus
 , usbutils
-, xorg
+, libxcb
 , python3Packages
 , gobject-introspection
 , gtk3
@@ -34,7 +34,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-H++kQ3Fxw56avEsSE1ctu5p0s50s0eQ+jL5zXS3AA94=";
   };
 
-  postPatch = ''
+  preConfigure = ''
     patchShebangs scripts
 
     substituteInPlace scripts/build-styles.sh \
@@ -58,7 +58,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = with python3Packages; [
-    xorg.libxcb
+    libxcb
     colour
     colorama
     setproctitle
@@ -71,7 +71,7 @@ python3Packages.buildPythonApplication rec {
     libappindicator-gtk3
   ];
 
-  nativePropagatedBuildInputs = [
+  propagatedNativeBuildInputs = [
     gobject-introspection
     gtk3
     gdk-pixbuf
