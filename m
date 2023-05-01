From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] odamex: move to games/doom-ports
Date: Mon, 01 May 2023 19:28:56 +0000
Message-ID: <229348.patch.46592da8c987@nixpkgs.nixlore.dev>
In-Reply-To: <229348@nixpkgs.nixlore.dev>
References: <229348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229348/commits/46592da8c98765e878f8f64c0aced6ab79138e4e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/odamex/default.nix | 54 ++++++++++++++++++++++++
 pkgs/games/odamex/default.nix            | 54 ------------------------
 pkgs/top-level/all-packages.nix          |  4 +-
 3 files changed, 56 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/games/doom-ports/odamex/default.nix
 delete mode 100644 pkgs/games/odamex/default.nix

diff --git a/pkgs/games/doom-ports/odamex/default.nix b/pkgs/games/doom-ports/odamex/default.nix
new file mode 100644
index 000000000000..5fc1b57be5dc
--- /dev/null
+++ b/pkgs/games/doom-ports/odamex/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchurl
+, cmake
+, pkg-config
+, makeWrapper
+, SDL
+, SDL_mixer
+, SDL_net
+, wxGTK32
+}:
+
+stdenv.mkDerivation rec {
+  pname = "odamex";
+  version = "0.9.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.bz2";
+    sha256 = "sha256-WBqO5fWzemw1kYlY192v0nnZkbIEVuWmjWYMy+1ODPQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    SDL
+    SDL_mixer
+    SDL_net
+    wxGTK32
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  '' + (if stdenv.isDarwin then ''
+    mkdir -p $out/{Applications,bin}
+    mv odalaunch/odalaunch.app $out/Applications
+    makeWrapper $out/{Applications/odalaunch.app/Contents/MacOS,bin}/odalaunch
+  '' else ''
+    make install
+  '') + ''
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "http://odamex.net/";
+    description = "A client/server port for playing old-school Doom online";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ MP2E ];
+  };
+}
diff --git a/pkgs/games/odamex/default.nix b/pkgs/games/odamex/default.nix
deleted file mode 100644
index 5fc1b57be5dc..000000000000
--- a/pkgs/games/odamex/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, cmake
-, pkg-config
-, makeWrapper
-, SDL
-, SDL_mixer
-, SDL_net
-, wxGTK32
-}:
-
-stdenv.mkDerivation rec {
-  pname = "odamex";
-  version = "0.9.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.bz2";
-    sha256 = "sha256-WBqO5fWzemw1kYlY192v0nnZkbIEVuWmjWYMy+1ODPQ=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs = [
-    SDL
-    SDL_mixer
-    SDL_net
-    wxGTK32
-  ];
-
-  installPhase = ''
-    runHook preInstall
-  '' + (if stdenv.isDarwin then ''
-    mkdir -p $out/{Applications,bin}
-    mv odalaunch/odalaunch.app $out/Applications
-    makeWrapper $out/{Applications/odalaunch.app/Contents/MacOS,bin}/odalaunch
-  '' else ''
-    make install
-  '') + ''
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "http://odamex.net/";
-    description = "A client/server port for playing old-school Doom online";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ MP2E ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec3531f8adf6..f9083851802d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35757,6 +35757,8 @@ with pkgs;
 
   gzdoom = callPackage ../games/doom-ports/gzdoom { };
 
+  odamex = callPackage ../games/doom-ports/odamex { };
+
   ### GAMES/LGAMES
 
   barrage = callPackage ../games/lgames/barrage { };
@@ -36395,8 +36397,6 @@ with pkgs;
 
   nxengine-evo = callPackage ../games/nxengine-evo { };
 
-  odamex = callPackage ../games/odamex { };
-
   oilrush = callPackage ../games/oilrush { };
 
   onscripter-en = callPackage ../games/onscripter-en { };
