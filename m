From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_compat: Fix on Darwin
Date: Thu, 08 Sep 2022 21:09:51 +0000
Message-ID: <190390.patch.bb5173dc0920@nixpkgs.nixlore.dev>
In-Reply-To: <190390@nixpkgs.nixlore.dev>
References: <190390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190390/commits/bb5173dc0920250c2f2454ee3f207a7ad4883528
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/SDL_compat/default.nix          | 23 ++++++++++++++++---
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/SDL_compat/default.nix b/pkgs/development/libraries/SDL_compat/default.nix
index 2716b7d2954d..be88ddd95fd5 100644
--- a/pkgs/development/libraries/SDL_compat/default.nix
+++ b/pkgs/development/libraries/SDL_compat/default.nix
@@ -1,9 +1,12 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , pkg-config
 , SDL2
+, libiconv
+, Cocoa
 , libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
 , openglSupport ? libGLSupported
 , libGL
@@ -25,9 +28,20 @@ stdenv.mkDerivation rec {
     hash = "sha256-PDGlMI8q74JaqMQ5oX9Zt5CEr7frFQWECbuwq5g25eg=";
   };
 
+  patches = optionals stdenv.hostPlatform.isDarwin [
+    # Fix broken install name in dylib, https://github.com/libsdl-org/sdl12-compat/issues/194
+    # Remove when bump > 1.2.52
+    (fetchpatch {
+      name = "SDL_compat-fix-install-name.patch";
+      url = "https://github.com/libsdl-org/sdl12-compat/commit/5642d47ae489f2eb362cece2464ecc466a700ed5.patch";
+      sha256 = "sha256-kQ5H8gXjTZVHHRF6UpgXKl3NIy87iULcc2iCsYt5Hqo=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake pkg-config ];
 
   propagatedBuildInputs = [ SDL2 ]
+    ++ optionals stdenv.hostPlatform.isDarwin [ libiconv Cocoa ]
     ++ optionals openglSupport [ libGL libGLU ];
 
   enableParallelBuilding = true;
@@ -35,15 +49,18 @@ stdenv.mkDerivation rec {
   setupHook = ../SDL/setup-hook.sh;
 
   postFixup = ''
-    for lib in $out/lib/*.so* ; do
+    for lib in $out/lib/*${stdenv.hostPlatform.extensions.sharedLibrary}* ; do
       if [[ -L "$lib" ]]; then
-        patchelf --set-rpath "$(patchelf --print-rpath $lib):${makeLibraryPath propagatedBuildInputs}" "$lib"
+        ${if stdenv.hostPlatform.isDarwin then ''
+          install_name_tool ${lib.strings.concatMapStrings (x: " -add_rpath ${makeLibraryPath [x]} ") propagatedBuildInputs} "$lib"
+        '' else ''
+          patchelf --set-rpath "$(patchelf --print-rpath $lib):${makeLibraryPath propagatedBuildInputs}" "$lib"
+        ''}
       fi
     done
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A cross-platform multimedia library - build SDL 1.2 applications against 2.0";
     homepage = "https://www.libsdl.org/";
     license = licenses.zlib;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e73851eb2c8..370953f715f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21381,7 +21381,9 @@ with pkgs;
     libGLU = null;
   });
 
-  SDL_compat = callPackage ../development/libraries/SDL_compat { };
+  SDL_compat = callPackage ../development/libraries/SDL_compat {
+    inherit (darwin.apple_sdk.frameworks) Cocoa;
+  };
 
   SDL = SDL_classic;
 
