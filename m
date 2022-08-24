From: "Solene Rapenne" <solene@perso.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-wallpaperengine: init at 2022-08-22
Date: Wed, 24 Aug 2022 07:50:06 +0000
Message-ID: <188136.patch.afc7d9d9b534@nixpkgs.nixlore.dev>
In-Reply-To: <188136@nixpkgs.nixlore.dev>
References: <188136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188136/commits/afc7d9d9b534eac55ed0f865149d7afc3ec55278
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux-wallpaperengine/default.nix         | 70 +++++++++++++++++++
 .../linux-wallpaperengine/sdl-path.patch      | 20 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/applications/graphics/linux-wallpaperengine/default.nix
 create mode 100644 pkgs/applications/graphics/linux-wallpaperengine/sdl-path.patch

diff --git a/pkgs/applications/graphics/linux-wallpaperengine/default.nix b/pkgs/applications/graphics/linux-wallpaperengine/default.nix
new file mode 100644
index 000000000000..ec72ed8a6e49
--- /dev/null
+++ b/pkgs/applications/graphics/linux-wallpaperengine/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, cmake
+, fetchFromGitHub
+, ffmpeg
+, freeglut
+, glew
+, glm
+, glfw
+, libGL
+, libXpm
+, libXrandr
+, libXxf86vm
+, lz4
+, pkg-config
+, SDL
+, SDL_mixer
+, stdenv
+, zlib
+, freeimage
+}:
+
+stdenv.mkDerivation rec {
+  pname = "linux-wallpaperengine";
+  version = "unstable-2022-10-31";
+
+  src = fetchFromGitHub {
+    owner = "Almamu";
+    repo = pname;
+    rev = "cb6f05ff2774a832b6fcba6678d8765995f0af3e";
+    sha256 = "sha256-f9szX+eLOII5zUCdTQjWcS38WNMCysJErrexxXARJdQ=";
+  };
+
+  patches = [
+    ./sdl-path.patch
+  ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [
+    freeimage
+    ffmpeg
+    freeglut
+    glew
+    glm
+    libGL
+    glfw
+    libXpm
+    libXrandr
+    libXxf86vm
+    lz4
+    SDL
+    SDL_mixer.all
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp linux-wallpaperengine $out/bin
+
+    runHook postInstall
+  '';
+
+
+  meta = with lib; {
+    description = "Wallpaper engine compatible with linux";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/graphics/linux-wallpaperengine/sdl-path.patch b/pkgs/applications/graphics/linux-wallpaperengine/sdl-path.patch
new file mode 100644
index 000000000000..fb0887048b50
--- /dev/null
+++ b/pkgs/applications/graphics/linux-wallpaperengine/sdl-path.patch
@@ -0,0 +1,20 @@
+--- source/main.cpp.bak	2022-08-02 18:17:47.102786517 +0200
++++ source/main.cpp	2022-08-02 18:17:58.708923529 +0200
+@@ -2,8 +2,8 @@
+ #include <getopt.h>
+ #include <stdlib.h>
+ #include <unistd.h>
+-#include <SDL_mixer.h>
+-#include <SDL.h>
++#include <SDL/SDL_mixer.h>
++#include <SDL/SDL.h>
+ #include <FreeImage.h>
+ #include <sys/stat.h>
+ #include <GL/glew.h>
+@@ -432,4 +432,4 @@
+     delete context;
+ 
+     return 0;
+-}
+\ Pas de fin de ligne à la fin du fichier
++}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8fc9a535480..97538fb36ba9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1367,6 +1367,8 @@ with pkgs;
 
   linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
 
+  linux-wallpaperengine = callPackage ../applications/graphics/linux-wallpaperengine { };
+
   metapixel = callPackage ../tools/graphics/metapixel { };
 
   midimonster = callPackage ../tools/audio/midimonster { };
