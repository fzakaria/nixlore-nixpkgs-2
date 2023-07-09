From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] starruler2: init at 2022-08-30
Date: Sun, 09 Jul 2023 14:09:11 +0000
Message-ID: <242480.patch.7c83c3035a48@nixpkgs.nixlore.dev>
In-Reply-To: <242480@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480/commits/7c83c3035a4850a6620a21c00cb3e70302870b1e
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/starruler2/data.nix    | 34 +++++++++++++
 pkgs/games/starruler2/default.nix | 65 ++++++++++++++++++++++++
 pkgs/games/starruler2/engine.nix  | 82 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 4 files changed, 183 insertions(+)
 create mode 100644 pkgs/games/starruler2/data.nix
 create mode 100644 pkgs/games/starruler2/default.nix
 create mode 100644 pkgs/games/starruler2/engine.nix

diff --git a/pkgs/games/starruler2/data.nix b/pkgs/games/starruler2/data.nix
new file mode 100644
index 000000000000..dd2e45430401
--- /dev/null
+++ b/pkgs/games/starruler2/data.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "starruler2-data";
+  version = "2022-08-30";
+
+  src = fetchFromGitHub {
+    owner = "OpenSRProject";
+    repo = "OpenStarRuler-Data";
+    rev = "681d87467f7e6bbdc3dddbbe4c6ab7a77fe0a781";
+    hash = "sha256-MaGPbfSv3/j98seR+p2mVOf2zJ4A6Fc+W03SesgnPpU=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    dir="$out/share/games/starruler2"
+    mkdir -p $dir
+    mv data locales maps mods scripts credits.txt sr2.icns sr2.ico "$dir"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A massive-scale 4X/RTS game set in space -- data files";
+    homepage = "https://github.com/OpenSRProject/OpenStarRuler-Data";
+    license = with licenses; [mit cc-by-nc-20]; # Art assets are licensed as CC-BY-NC 2.0.
+    maintainers = with maintainers; [justinlovinger];
+    hydraPlatforms = [];
+  };
+}
diff --git a/pkgs/games/starruler2/default.nix b/pkgs/games/starruler2/default.nix
new file mode 100644
index 000000000000..5c5346e27799
--- /dev/null
+++ b/pkgs/games/starruler2/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  makeWrapper,
+  # Path to directory containing music for the game,
+  # such as `data/music` from the commercial version.
+  musicPath ? null,
+  # Paths of mods to add.
+  modPaths ? [],
+}: let
+  data = callPackage ./data.nix {};
+  engine = callPackage ./engine.nix {};
+in
+  # The game is mostly implemented in Angelscript,
+  # a scripting language.
+  # For security,
+  # the Angelscript runtime refuses to load files outside particular directories.
+  # If we symlink `data` files,
+  # such as by using `buildEnv`,
+  # Angelscript will not load those files,
+  # and the game will not run.
+  # We must instead `cp` files.
+  stdenv.mkDerivation {
+    pname = "starruler2";
+    version = lib.trivial.max data.version engine.version;
+
+    phases = ["installPhase"];
+
+    nativeBuildInputs = [makeWrapper];
+
+    installPhase = ''
+      runHook preInstall
+
+      game="$out/share/games/starruler2"
+      mkdir -p "$out/bin"
+
+      cp -r "${data}/share" "$out/share"
+
+      ${
+        lib.optionalString (musicPath != null) ''
+          cp -r "${musicPath}" "$game/data/music"
+        ''
+      }
+
+      ${
+        lib.optionalString (modPaths != []) ''
+          cp -r ${lib.concatStringsSep " " (map (path: ''"${path}"'') modPaths)} "$game/mods"
+        ''
+      }
+
+      makeWrapper "${engine}/bin/starruler2" "$out/bin/starruler2" --chdir "$game"
+
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      description = "A massive-scale 4X/RTS game set in space";
+      homepage = "https://github.com/OpenSRProject";
+      license = lib.unique (lib.toList engine.meta.license ++ lib.toList data.meta.license);
+      platforms = engine.meta.platforms;
+      maintainers = with maintainers; [justinlovinger];
+      hydraPlatforms = [];
+    };
+  }
diff --git a/pkgs/games/starruler2/engine.nix b/pkgs/games/starruler2/engine.nix
new file mode 100644
index 000000000000..9141020437db
--- /dev/null
+++ b/pkgs/games/starruler2/engine.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bzip2,
+  cmake,
+  curl,
+  freetype,
+  glew,
+  libGLU,
+  libogg,
+  libpng,
+  libvorbis,
+  libXi,
+  libXrandr,
+  libXxf86vm,
+  openal,
+  which,
+  zlib,
+}:
+stdenv.mkDerivation {
+  pname = "starruler2-engine";
+  version = "2022-05-27";
+
+  src = fetchFromGitHub {
+    owner = "OpenSRProject";
+    repo = "OpenStarRuler";
+    rev = "db86ab0c173abf4b5fba2a4acd8704b5fd9dfec5";
+    hash = "sha256-FH2hWTdL1wNYjcsZ5kVD5qkJZ71BVtjg8QIiVY49K/A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    which
+  ];
+
+  buildInputs = [
+    bzip2
+    curl
+    freetype
+    glew
+    libGLU
+    libogg
+    libpng
+    libvorbis
+    libXi
+    libXrandr
+    libXxf86vm
+    openal
+    zlib
+  ];
+
+  NLTO = 1; # LTO fails in Nix.
+
+  # CMake is only used for the nested GLFW build,
+  # not the top-level build.
+  dontUseCmakeConfigure = true;
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    mv bin/lin64/StarRuler2.bin "$out/bin/starruler2"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A massive-scale 4X/RTS game set in space -- engine";
+    homepage = "https://github.com/OpenSRProject/OpenStarRuler";
+    license = licenses.mit;
+    # 32-bit Linux may be supported,
+    # but will require testing
+    # and changes to `installPhase`,
+    # at the least.
+    # Darwin may require upstream changes.
+    platforms = ["x86_64-linux"];
+    maintainers = with maintainers; [justinlovinger];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65c066000d52..6ab0c05807be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37556,6 +37556,8 @@ with pkgs;
 
   shipwright = callPackage ../games/shipwright { };
 
+  starruler2 = callPackage ../games/starruler2 { };
+
   wipeout-rewrite = callPackage ../games/wipeout-rewrite {
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
