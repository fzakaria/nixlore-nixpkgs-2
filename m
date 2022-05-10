From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] vogl: drop
Date: Tue, 10 May 2022 20:40:58 +0000
Message-ID: <172383.patch.70aad78d1931@nixpkgs.nixlore.dev>
In-Reply-To: <172383@nixpkgs.nixlore.dev>
References: <172383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172383/commits/70aad78d1931a1496bc5ead8a444422c69d2a7e8
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since 2019-10-07
---
 pkgs/development/tools/vogl/default.nix | 57 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 2 files changed, 59 deletions(-)
 delete mode 100644 pkgs/development/tools/vogl/default.nix

diff --git a/pkgs/development/tools/vogl/default.nix b/pkgs/development/tools/vogl/default.nix
deleted file mode 100644
index 2e9e8936ddb1..000000000000
--- a/pkgs/development/tools/vogl/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ mkDerivation, lib, fetchFromGitHub
-, cmake, git, pkg-config, wget, zip
-, qtbase, qtx11extras
-, libdwarf, libjpeg_turbo, libunwind, xz, tinyxml, libX11
-, SDL2, SDL2_gfx, SDL2_image, SDL2_ttf
-, freeglut, libGLU
-, fetchpatch
-}:
-
-mkDerivation {
-  pname = "vogl";
-  version = "2016-05-13";
-
-  src = fetchFromGitHub {
-    owner  = "deepfire";
-    repo   = "vogl";
-    rev    = "cbc5f1853e294b363f16c4e00b3e0c49dbf74559";
-    sha256 = "17gwd73x3lnqv6ccqs48pzqwbzjhbn41c0x0l5zzirhiirb3yh0n";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "fix-qt59.patch";
-      url = "https://github.com/ValveSoftware/vogl/commit/be3d85f.patch";
-      sha256 = "1yh4jd35mds337waqxdw3w22w7ghn05b5jm7fb4iihl39mhq6qyv";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake pkg-config ];
-
-  buildInputs = [
-    git wget zip
-    qtbase qtx11extras
-    libdwarf libjpeg_turbo libunwind xz tinyxml libX11
-    SDL2 SDL2_gfx SDL2_image SDL2_ttf
-    freeglut libGLU
-  ];
-
-  dontUseCmakeBuildDir = true;
-  preConfigure = ''
-    cmakeDir=$PWD
-    mkdir -p vogl/vogl_build/release64 && cd $_
-  '';
-  cmakeFlags = [
-    "-DCMAKE_VERBOSE=On"
-    "-DBUILD_X64=On"
-  ];
-
-  meta = with lib; {
-    description = "OpenGL capture / playback debugger";
-    homepage = "https://github.com/ValveSoftware/vogl";
-    license = licenses.mit;
-    maintainers = [ maintainers.deepfire ];
-    platforms = [ "x86_64-linux" "i686-linux" ];
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1062cf167f7d..f48b2195a81a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30377,8 +30377,6 @@ with pkgs;
 
   vocal = callPackage ../applications/audio/vocal { };
 
-  vogl = libsForQt5.callPackage ../development/tools/vogl { };
-
   volnoti = callPackage ../applications/misc/volnoti { };
 
   vorbis-tools = callPackage ../applications/audio/vorbis-tools {
