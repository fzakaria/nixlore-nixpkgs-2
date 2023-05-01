From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] rbdoom-3-bfg: move to games/doom-ports
Date: Mon, 01 May 2023 19:28:58 +0000
Message-ID: <229348.patch.295b927e1817@nixpkgs.nixlore.dev>
In-Reply-To: <229348@nixpkgs.nixlore.dev>
References: <229348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229348/commits/295b927e181746e394f3e4799feb26d4bd438abd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../games/doom-ports/rbdoom-3-bfg/default.nix | 78 +++++++++++++++++++
 pkgs/games/rbdoom-3-bfg/default.nix           | 78 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 80 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/games/doom-ports/rbdoom-3-bfg/default.nix
 delete mode 100644 pkgs/games/rbdoom-3-bfg/default.nix

diff --git a/pkgs/games/doom-ports/rbdoom-3-bfg/default.nix b/pkgs/games/doom-ports/rbdoom-3-bfg/default.nix
new file mode 100644
index 000000000000..6fcfb84a689d
--- /dev/null
+++ b/pkgs/games/doom-ports/rbdoom-3-bfg/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, directx-shader-compiler
+, libGLU
+, libpng
+, libjpeg_turbo
+, openal
+, rapidjson
+, SDL2
+, vulkan-headers
+, vulkan-loader
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rbdoom-3-bfg";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "RobertBeckebans";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-jO1+Evk17JUjvYl6QOVAn+pWwr/G8gWMae5CwMhgYZI=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace neo/extern/nvrhi/tools/shaderCompiler/CMakeLists.txt \
+      --replace "AppleClang" "Clang"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    directx-shader-compiler
+  ];
+
+  buildInputs = [
+    libGLU
+    libpng
+    libjpeg_turbo
+    openal
+    rapidjson
+    SDL2
+    vulkan-headers
+    vulkan-loader
+    zlib
+  ];
+
+  cmakeDir = "../neo";
+  cmakeFlags = [
+    "-DFFMPEG=OFF"
+    "-DBINKDEC=ON"
+    "-DUSE_SYSTEM_LIBGLEW=ON"
+    "-DUSE_SYSTEM_LIBPNG=ON"
+    "-DUSE_SYSTEM_LIBJPEG=ON"
+    "-DUSE_SYSTEM_RAPIDJSON=ON"
+    "-DUSE_SYSTEM_ZLIB=ON"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install RBDoom3BFG $out/bin/RBDoom3BFG
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/RobertBeckebans/RBDOOM-3-BFG";
+    description = "Doom 3 BFG Edition with modern engine features";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ Zaechus ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
deleted file mode 100644
index 6fcfb84a689d..000000000000
--- a/pkgs/games/rbdoom-3-bfg/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, directx-shader-compiler
-, libGLU
-, libpng
-, libjpeg_turbo
-, openal
-, rapidjson
-, SDL2
-, vulkan-headers
-, vulkan-loader
-, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rbdoom-3-bfg";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "RobertBeckebans";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-jO1+Evk17JUjvYl6QOVAn+pWwr/G8gWMae5CwMhgYZI=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    substituteInPlace neo/extern/nvrhi/tools/shaderCompiler/CMakeLists.txt \
-      --replace "AppleClang" "Clang"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    directx-shader-compiler
-  ];
-
-  buildInputs = [
-    libGLU
-    libpng
-    libjpeg_turbo
-    openal
-    rapidjson
-    SDL2
-    vulkan-headers
-    vulkan-loader
-    zlib
-  ];
-
-  cmakeDir = "../neo";
-  cmakeFlags = [
-    "-DFFMPEG=OFF"
-    "-DBINKDEC=ON"
-    "-DUSE_SYSTEM_LIBGLEW=ON"
-    "-DUSE_SYSTEM_LIBPNG=ON"
-    "-DUSE_SYSTEM_LIBJPEG=ON"
-    "-DUSE_SYSTEM_RAPIDJSON=ON"
-    "-DUSE_SYSTEM_ZLIB=ON"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    install RBDoom3BFG $out/bin/RBDoom3BFG
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/RobertBeckebans/RBDOOM-3-BFG";
-    description = "Doom 3 BFG Edition with modern engine features";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ Zaechus ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 180b06a7efab..8b02eb1bcf62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35741,8 +35741,6 @@ with pkgs;
 
   keeperrl = callPackage ../games/keeperrl { };
 
-  rbdoom-3-bfg = callPackage ../games/rbdoom-3-bfg { };
-
   ### GAMES/DOOM-PORTS
 
   doomseeker = qt5.callPackage ../games/doom-ports/doomseeker { };
@@ -35761,6 +35759,8 @@ with pkgs;
 
   prboom-plus = callPackage ../games/doom-ports/prboom-plus { };
 
+  rbdoom-3-bfg = callPackage ../games/doom-ports/rbdoom-3-bfg { };
+
   ### GAMES/LGAMES
 
   barrage = callPackage ../games/lgames/barrage { };
