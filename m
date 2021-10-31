From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 20:25:43 +0000
Message-ID: <144037.patch.a1d9b04db170@nixpkgs.nixlore.dev>
In-Reply-To: <144037@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037/commits/a1d9b04db170b7d55c3e84fbd47f2c65a6736a98
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/marble-marcher/default.nix | 67 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/games/marble-marcher/default.nix

diff --git a/pkgs/games/marble-marcher/default.nix b/pkgs/games/marble-marcher/default.nix
new file mode 100644
index 000000000000..a094691bcea6
--- /dev/null
+++ b/pkgs/games/marble-marcher/default.nix
@@ -0,0 +1,67 @@
+{ lib, stdenv, fetchFromGitHub, makeWrapper, cmake, eigen, sfml, libglvnd }:
+let
+  pname = "marble-marcher";
+
+  # The game doesn’t have any versions in GitHub.
+  # Just taking a commit from the top of the “master” branch.
+  version = "unstable-2019-04-22";
+
+  src = fetchFromGitHub {
+    owner = "HackerPoet";
+    repo = "MarbleMarcher";
+    rev = "478afb8ea9c894d6d8b961583aa557e2f63d6198";
+    sha256 = "1kpn9wnf14wm7867dp3lhb10065h4vzy101gab18zkphlwl1dbwq";
+  };
+  assets = stdenv.mkDerivation {
+    pname = "${pname}-assets-pack";
+    inherit version src;
+    installPhase = ''
+      mkdir -p -- "$out/assets" || exit
+      cp -- "$src/assets/"* "$out/assets" || exit
+    '';
+    meta = with lib; {
+      homepage = "https://codeparade.itch.io/marblemarcher";
+      description = "Assets for MarbleMarcher videogame";
+      maintainers = with maintainers; [ unclechu ];
+      platforms = platforms.linux;
+
+      # This assets pack contains:
+      # - A couple of fonts (CC-BY-SA 3.0 and SIL OFL 1.1, with license text files)
+      # - Vertex and fragment shaders under GNU/GPLv2 and later
+      # - Images (png, ico) with not clear license
+      # - Audio files (wav, ogg) with not clear license
+      license = licenses.unfree;
+    };
+  };
+in stdenv.mkDerivation {
+  inherit pname version src;
+  nativeBuildInputs = [ cmake makeWrapper ];
+  buildInputs = [ eigen sfml libglvnd ];
+  buildPhase = ''
+    mkdir build || exit
+    (cd build && cmake "$src") || exit
+    cmake --build build || exit
+  '';
+  installPhase = ''
+    mkdir -p -- "$out"/bin || exit
+    cp -- build/MarbleMarcher "$out"/bin || exit
+    wrapProgram "$out/bin/MarbleMarcher" \
+      --run ${lib.escapeShellArg "cd -- ${lib.escapeShellArg assets}"} || exit
+  '';
+  meta = with lib; {
+    homepage = "https://codeparade.itch.io/marblemarcher";
+    description = "A videogame based on fractal physics engine";
+    longDescription = ''
+      Marble Marcher is a video game demo that uses a fractal physics engine and
+      fully procedural rendering to produce beautiful and unique gameplay unlike
+      anything you've seen before.
+
+      The goal of the game is to reach the flag as quickly as possible. But be
+      careful not to fall off the level or get crushed by the fractal! There are
+      24 levels to unlock.
+    '';
+    maintainers = with maintainers; [ unclechu ];
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f2dbf153c3e..524e7ba4589c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21005,6 +21005,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
+  marble-marcher = callPackage ../games/marble-marcher {};
+
   mongodb = hiPrio mongodb-3_4;
 
   mongodb-3_4 = callPackage ../servers/nosql/mongodb/v3_4.nix {
