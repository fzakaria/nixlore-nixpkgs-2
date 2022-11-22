From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Tue, 22 Nov 2022 23:32:51 +0000
Message-ID: <202449.patch.f35d4556c20d@nixpkgs.nixlore.dev>
In-Reply-To: <202449@nixpkgs.nixlore.dev>
References: <202449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202449/commits/f35d4556c20d66d00dd8773f31df518847a204cf
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/polychromatic/default.nix            | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index d1cdc0df60c4..42143cbc9772 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -42,6 +42,15 @@ python3Packages.buildPythonApplication rec {
   preConfigure = ''
     scripts/build-styles.sh
   '';
+  nativeBuildInputs = with python3Packages; [
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    sassc
+    wrapGAppsHook
+    qt5.wrapQtAppsHook
+  ];
 
   propagatedBuildInputs = with python3Packages; [
     colorama
@@ -58,18 +67,6 @@ python3Packages.buildPythonApplication rec {
     usbutils
   ];
 
-  nativeBuildInputs = with python3Packages; [
-    gettext
-    gobject-introspection
-    meson
-    ninja
-    sassc
-    wrapGAppsHook
-    qt5.wrapQtAppsHook
-  ];
-
-
-
   dontWrapGapps = true;
   dontWrapQtApps = true;
 
