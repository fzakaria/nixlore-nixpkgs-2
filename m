From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] eternity: move to games/doom-ports
Date: Mon, 01 May 2023 19:28:54 +0000
Message-ID: <229348.patch.c8afae37eb74@nixpkgs.nixlore.dev>
In-Reply-To: <229348@nixpkgs.nixlore.dev>
References: <229348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229348/commits/c8afae37eb742b1b022e52df63c9c9f40a8ee8fe
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doom-ports/eternity-engine/default.nix    | 31 +++++++++++++++++++
 pkgs/games/eternity-engine/default.nix        | 31 -------------------
 pkgs/top-level/all-packages.nix               |  4 +--
 3 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/games/doom-ports/eternity-engine/default.nix
 delete mode 100644 pkgs/games/eternity-engine/default.nix

diff --git a/pkgs/games/doom-ports/eternity-engine/default.nix b/pkgs/games/doom-ports/eternity-engine/default.nix
new file mode 100644
index 000000000000..cdff7fab1e12
--- /dev/null
+++ b/pkgs/games/doom-ports/eternity-engine/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, cmake, libGL, SDL2, SDL2_mixer, SDL2_net, fetchFromGitHub, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "eternity-engine";
+  version = "4.02.00";
+  src = fetchFromGitHub {
+    owner = "team-eternity";
+    repo = "eternity";
+    rev = version;
+    sha256 = "0dlz7axbiw003bgwk2hl43w8r2bwnxhi042i1xwdiwaja0cpnf5y";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake makeWrapper ];
+  buildInputs = [ libGL SDL2 SDL2_mixer SDL2_net ];
+
+  installPhase = ''
+    install -Dm755 eternity/eternity $out/lib/eternity/eternity
+    cp -r $src/base $out/lib/eternity/base
+    mkdir $out/bin
+    makeWrapper $out/lib/eternity/eternity $out/bin/eternity
+  '';
+
+  meta = {
+    homepage = "https://doomworld.com/eternity";
+    description = "New school Doom port by James Haley";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ MP2E ];
+  };
+}
diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
deleted file mode 100644
index cdff7fab1e12..000000000000
--- a/pkgs/games/eternity-engine/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, cmake, libGL, SDL2, SDL2_mixer, SDL2_net, fetchFromGitHub, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  pname = "eternity-engine";
-  version = "4.02.00";
-  src = fetchFromGitHub {
-    owner = "team-eternity";
-    repo = "eternity";
-    rev = version;
-    sha256 = "0dlz7axbiw003bgwk2hl43w8r2bwnxhi042i1xwdiwaja0cpnf5y";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ cmake makeWrapper ];
-  buildInputs = [ libGL SDL2 SDL2_mixer SDL2_net ];
-
-  installPhase = ''
-    install -Dm755 eternity/eternity $out/lib/eternity/eternity
-    cp -r $src/base $out/lib/eternity/base
-    mkdir $out/bin
-    makeWrapper $out/lib/eternity/eternity $out/bin/eternity
-  '';
-
-  meta = {
-    homepage = "https://doomworld.com/eternity";
-    description = "New school Doom port by James Haley";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ MP2E ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae1405ebba16..15d5cb178753 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35753,6 +35753,8 @@ with pkgs;
 
   enyo-launcher = libsForQt5.callPackage ../games/doom-ports/enyo-launcher { };
 
+  eternity = callPackage ../games/doom-ports/eternity-engine { };
+
   ### GAMES/LGAMES
 
   barrage = callPackage ../games/lgames/barrage { };
@@ -36039,8 +36041,6 @@ with pkgs;
 
   endless-sky = callPackage ../games/endless-sky { };
 
-  eternity = callPackage ../games/eternity-engine { };
-
   extremetuxracer = callPackage ../games/extremetuxracer {
     libpng = libpng12;
   };
