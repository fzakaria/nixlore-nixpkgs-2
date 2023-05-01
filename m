From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] eureka-editor: move to games/doom-ports
Date: Mon, 01 May 2023 19:29:02 +0000
Message-ID: <229348.patch.b14d7fbe44f2@nixpkgs.nixlore.dev>
In-Reply-To: <229348@nixpkgs.nixlore.dev>
References: <229348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229348/commits/b14d7fbe44f2e853132f1572fff224adbaa1a95b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/eureka-editor/default.nix            | 36 -------------------
 .../doom-ports/eureka-editor/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +--
 3 files changed, 38 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/misc/eureka-editor/default.nix
 create mode 100644 pkgs/games/doom-ports/eureka-editor/default.nix

diff --git a/pkgs/applications/misc/eureka-editor/default.nix b/pkgs/applications/misc/eureka-editor/default.nix
deleted file mode 100644
index 6beae458d293..000000000000
--- a/pkgs/applications/misc/eureka-editor/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchzip, fltk, zlib, xdg-utils, xorg, libjpeg, libGLU }:
-
-stdenv.mkDerivation rec {
-  pname = "eureka-editor";
-  version = "1.27b";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/eureka-editor/Eureka/${lib.versions.majorMinor version}/eureka-${version}-source.tar.gz";
-    sha256 = "075w7xxsgbgh6dhndc1pfxb2h1s5fhsw28yl1c025gmx9bb4v3bf";
-  };
-
-  buildInputs = [ fltk zlib xdg-utils libjpeg xorg.libXinerama libGLU ];
-
-  enableParallelBuilding = true;
-
-  postPatch = ''
-    substituteInPlace src/main.cc --replace /usr/local $out
-    substituteInPlace Makefile    --replace /usr/local $out
-  '';
-
-  preInstall = ''
-    mkdir -p $out/bin $out/share/applications $out/share/icons $out/man/man6
-    cp misc/eureka.desktop $out/share/applications
-    cp misc/eureka.ico $out/share/icons
-    cp misc/eureka.6 $out/man/man6
-  '';
-
-  meta = with lib; {
-    homepage = "https://eureka-editor.sourceforge.net";
-    description = "A map editor for the classic DOOM games, and a few related games such as Heretic and Hexen";
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
-    badPlatforms = platforms.darwin;
-    maintainers = with maintainers; [ neonfuz ];
-  };
-}
diff --git a/pkgs/games/doom-ports/eureka-editor/default.nix b/pkgs/games/doom-ports/eureka-editor/default.nix
new file mode 100644
index 000000000000..6beae458d293
--- /dev/null
+++ b/pkgs/games/doom-ports/eureka-editor/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchzip, fltk, zlib, xdg-utils, xorg, libjpeg, libGLU }:
+
+stdenv.mkDerivation rec {
+  pname = "eureka-editor";
+  version = "1.27b";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/eureka-editor/Eureka/${lib.versions.majorMinor version}/eureka-${version}-source.tar.gz";
+    sha256 = "075w7xxsgbgh6dhndc1pfxb2h1s5fhsw28yl1c025gmx9bb4v3bf";
+  };
+
+  buildInputs = [ fltk zlib xdg-utils libjpeg xorg.libXinerama libGLU ];
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    substituteInPlace src/main.cc --replace /usr/local $out
+    substituteInPlace Makefile    --replace /usr/local $out
+  '';
+
+  preInstall = ''
+    mkdir -p $out/bin $out/share/applications $out/share/icons $out/man/man6
+    cp misc/eureka.desktop $out/share/applications
+    cp misc/eureka.ico $out/share/icons
+    cp misc/eureka.6 $out/man/man6
+  '';
+
+  meta = with lib; {
+    homepage = "https://eureka-editor.sourceforge.net";
+    description = "A map editor for the classic DOOM games, and a few related games such as Heretic and Hexen";
+    license = licenses.gpl2Plus;
+    platforms = platforms.all;
+    badPlatforms = platforms.darwin;
+    maintainers = with maintainers; [ neonfuz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26eda3fd3b0a..949b6b5ec887 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35665,8 +35665,6 @@ with pkgs;
 
   drumkv1 = libsForQt5.callPackage ../applications/audio/drumkv1 { };
 
-  eureka-editor = callPackage ../applications/misc/eureka-editor { };
-
   eureka-ideas = callPackage ../applications/misc/eureka-ideas {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -35747,6 +35745,8 @@ with pkgs;
 
   crispyDoom = callPackage ../games/doom-ports/crispy-doom { };
 
+  eureka-editor = callPackage ../games/doom-ports/eureka-editor { };
+
   enyo-launcher = libsForQt5.callPackage ../games/doom-ports/enyo-launcher { };
 
   eternity = callPackage ../games/doom-ports/eternity-engine { };
