From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xash3d: init at unstable-2023-07-02
Date: Sun, 18 Jun 2023 10:13:12 +0000
Message-ID: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392/commits/6c490dca2333ef29950ecd430cb4a87f3d76b356
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xash3d/default.nix   | 78 +++++++++++++++++++++++++++++++++
 pkgs/games/xash3d/games.nix     | 45 +++++++++++++++++++
 pkgs/games/xash3d/hlsdk.nix     | 52 ++++++++++++++++++++++
 pkgs/games/xash3d/wrapper.nix   | 60 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  3 ++
 5 files changed, 238 insertions(+)
 create mode 100644 pkgs/games/xash3d/default.nix
 create mode 100644 pkgs/games/xash3d/games.nix
 create mode 100644 pkgs/games/xash3d/hlsdk.nix
 create mode 100644 pkgs/games/xash3d/wrapper.nix

diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
new file mode 100644
index 000000000000..3a9054e86370
--- /dev/null
+++ b/pkgs/games/xash3d/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, ensureNewerSourcesForZipFilesHook
+, python3
+, pkg-config
+, wafHook
+, SDL2
+, libopus
+, freetype
+, fontconfig
+, gamedir ? "valve"
+, enableGl ? true # opengl renderer
+# the features below were not tested
+, dedicated ? false # dedicated server
+, enableBsp2 ? false # bsp2 support (for quake)
+, enableGles1 ? false # gles1 renderer (nanogl)
+, enableGles2 ? false # gles2 renderer (glwes)
+, enableGl4es ? false # gles2 renderer (gl4es)
+, enableSoft ? false # soft renderer
+, enableUtils ? false # mdldec
+}:
+
+stdenv.mkDerivation {
+  pname = "xash3d-unwrapped";
+  version = "unstable-2023-07-02";
+
+  src = fetchFromGitHub {
+    owner = "FWGS";
+    repo = "xash3d-fwgs";
+    rev = "5e878aae89ab1517eeeb259191bd6f2f88a6eccb";
+    fetchSubmodules = true;
+    sha256 = "IrKWF7TYL9QV5UCHjm1rxZ4ZGT+Hmoq0nOj+X+GoiPQ=";
+  };
+
+  nativeBuildInputs = [
+    ensureNewerSourcesForZipFilesHook
+    python3
+    pkg-config
+    wafHook
+  ];
+
+  buildInputs = [
+    SDL2
+    libopus
+    freetype
+    fontconfig
+  ];
+
+  wafConfigureFlags = [ "--enable-packaging" "--build-type=release" ]
+    ++ lib.optional dedicated "-d"
+    ++ lib.optionals (gamedir != "valve") [ "--gamedir" gamedir ]
+    ++ lib.optional enableBsp2 "--enable-bsp2"
+    ++ lib.optional enableGles1 "--enable-gles1"
+    ++ lib.optional enableGles2 "--enable-gles2"
+    ++ lib.optional enableGl4es "--enable-gl4es"
+    ++ lib.optional (!enableGl) "--disable-gl"
+    ++ lib.optional (!enableSoft) "--disable-soft"
+    ++ lib.optional enableUtils "--enable-utils"
+    ++ lib.optional stdenv.is64bit "-8"
+  ;
+
+  wafInstallFlags = [ "--destdir=/" ];
+
+  postInstall = ''
+    install -Dm644 game_launch/icon-xash-material.png $out/share/icons/hicolor/256x256/apps/xash3d.png
+  '';
+
+  meta = with lib; {
+    description = "A reimplementation of the GoldSrc Engine capable of running Half-Life and more";
+    homepage = "https://github.com/FWGS/xash3d-fwgs";
+    # https://github.com/FWGS/xash3d-fwgs/issues/63
+    license = with licenses; [ unfree ];
+    maintainers = with maintainers; [ TheBrainScrambler ];
+    platforms = platforms.linux;
+    mainProgram = "xash3d";
+  };
+}
diff --git a/pkgs/games/xash3d/games.nix b/pkgs/games/xash3d/games.nix
new file mode 100644
index 000000000000..256d740b1ede
--- /dev/null
+++ b/pkgs/games/xash3d/games.nix
@@ -0,0 +1,45 @@
+/* Each game needs its own version of the hlsdk.
+   There is a branch at upstream corresponding to each game's needed version.
+   For example for gearbox there is a opfor branch at
+   https://github.com/FWGS/hlsdk-portable/tree/opfor */
+{ lib, stdenv, fetchFromGitHub, callPackage }:
+
+let
+  games = {
+    valve = {
+      fullname = "Half-Life";
+      version = "unstable-2023-07-17";
+      rev = "8180cf60c270b933096506f61d07ed03ba3619af";
+      hash = "sha256-HPPsP2Y8LQFbMDek//xrsKaDULhDsdeTQyZYDnmOzt0=";
+      dllname = "hl";
+    };
+
+    bshift = {
+      fullname = "Half-Life: Blue Shift";
+      version = "unstable-2023-07-17";
+      rev = "818632f2baf2cf610c7fadbc2ec1ad906f1a8f29";
+      hash = "sha256-UymPWgiQKxZnPuoTCPdAaCMLmlZEjlr1aA5x+oYW6LI=";
+    };
+
+    gearbox = {
+      fullname = "Half-Life: Opposing Force";
+      version = "unstable-2023-07-17";
+      rev = "ee125707e2185d8bf3f35f8da67fafa893769c4f";
+      hash = "sha256-w4Gg5kTB6yUj+BZxDMLMEksMBAdjQlywHuFAROdTZBo=";
+      dllname = "opfor";
+    };
+  };
+
+  toDrv = name: attrs:
+    let
+      hlsdk = callPackage ./hlsdk.nix {
+        inherit name;
+        inherit (attrs) version rev hash;
+      };
+      game = callPackage ./wrapper.nix ({
+        inherit name hlsdk;
+        inherit (attrs) fullname;
+      } // lib.optionalAttrs (attrs ? dllname) { inherit (attrs) dllname; });
+  in lib.nameValuePair "xash3d-${name}" game;
+
+in lib.mapAttrs' toDrv games
diff --git a/pkgs/games/xash3d/hlsdk.nix b/pkgs/games/xash3d/hlsdk.nix
new file mode 100644
index 000000000000..a28cb457d564
--- /dev/null
+++ b/pkgs/games/xash3d/hlsdk.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, name
+, version
+, rev
+, hash
+, gamedir ? name
+# changing these was not tested
+, enableGoldsourceSupport ? true
+, enableVoicemgr ? false
+, enableBugfixes ? false
+, enableCrowbarIdleAnim ? false
+}:
+
+stdenv.mkDerivation {
+  pname = "hlsdk-${name}";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "FWGS";
+    repo = "hlsdk-portable";
+    inherit rev hash;
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = let
+    cmakeBool = (x: if x then "ON" else "OFF");
+  in [
+    "-DGAMEDIR=${gamedir}"
+    "-DGOLDSOURCE_SUPPORT=${cmakeBool enableGoldsourceSupport}"
+    "-DUSE_VOICEMGR=${cmakeBool enableVoicemgr}"
+    "-DBARNACLE_FIX_VISIBILITY=${cmakeBool enableBugfixes}"
+    "-DCROWBAR_DELAY_FIX=${cmakeBool enableBugfixes}"
+    "-DCROWBAR_FIX_RAPID_CROWBAR=${cmakeBool enableBugfixes}"
+    "-DGAUSS_OVERCHARGE_FIX=${cmakeBool enableBugfixes}"
+    "-DTRIPMINE_BEAM_DUPLICATION_FIX=${cmakeBool enableBugfixes}"
+    "-DHANDGRENADE_DEPLOY_FIX=${cmakeBool enableBugfixes}"
+    "-DWEAPONS_ANIMATION_TIMES_FIX=${cmakeBool enableBugfixes}"
+    "-DCROWBAR_IDLE_ANIM=${cmakeBool enableCrowbarIdleAnim}"
+  ] ++ (lib.optional stdenv.is64bit "-D64BIT=ON");
+
+  meta = with lib; {
+    description = "Portable Half-Life SDK for the game ${name}";
+    homepage = "https://github.com/FWGS/hlsdk-portable";
+    license = with licenses; [ unfree ];
+    maintainers = with maintainers; [ TheBrainScrambler ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/games/xash3d/wrapper.nix b/pkgs/games/xash3d/wrapper.nix
new file mode 100644
index 000000000000..1b6cf758acc8
--- /dev/null
+++ b/pkgs/games/xash3d/wrapper.nix
@@ -0,0 +1,60 @@
+{ writeShellScriptBin
+, makeDesktopItem
+, symlinkJoin
+, hlsdk
+, xash3d-unwrapped
+, name # codename, normally matches gamedir
+, fullname # the human readable name (e.g. "Half-Life: Opposing Force")
+, gamedir ? name # the name of the directory containing game data (e.g. "gearbox")
+, dllname ? name # ARGH why couldn't this just be always name (e.g. "opfor")
+}:
+
+let
+  description = "${fullname} running using the Xash3D engine, a GoldSrc reimplementation";
+
+  wrapper = writeShellScriptBin "xash3d-${name}" ''
+    if [ -z "$XDG_DATA_HOME" ]; then
+        export XDG_DATA_HOME="$HOME/.local/share"
+    fi
+
+    if [ -z "$XASH3D_BASEDIR" ]; then
+      export XASH3D_BASEDIR="$XDG_DATA_HOME/xash3d"
+    fi
+
+    if [ ! -d "$XASH3D_BASEDIR" ]; then
+      echo "$XASH3D_BASEDIR not found"
+      exit 1
+    fi
+
+    export XASH3D_EXTRAS_PAK1=${xash3d-unwrapped}/share/xash3d/valve/extras.pk3
+
+    flags_dll="-dll ${hlsdk}/${gamedir}/dlls/${dllname}_amd64.so"
+    flags_clientlib="-clientlib ${hlsdk}/${gamedir}/cl_dlls/client_amd64.so"
+
+    export LD_LIBRARY_PATH=${xash3d-unwrapped}/lib/xash3d
+
+    exec ${xash3d-unwrapped}/bin/xash3d -game ${gamedir} $flags_dll $flags_clientlib "$@"
+  '';
+
+  desktopItem = makeDesktopItem {
+    inherit name;
+    desktopName = fullname;
+    comment = description;
+    exec = "xash3d-${name}";
+    # The game's icon is in the assets, which we may not have at build time
+    # so we use the xash3d icon.
+    icon = "xash3d";
+    categories = [ "Game" ];
+  };
+in symlinkJoin {
+  name = "xash3d-${name}";
+  paths = [ wrapper desktopItem ];
+  meta = xash3d-unwrapped.meta // {
+    inherit description;
+    longDescription = ''
+      To be able to run ${fullname} with Xash3D, you must first copy the "${gamedir}"
+      folder of your existing ${fullname} installating to $XASH3D_BASEDIR.
+      By default, $XASH3D_BASEDIR is $XDG_DATA_HOME/xash3d, but you can also set the environment variable.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53fd67660638..5515a68c6e16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37374,6 +37374,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
+  xash3d-unwrapped = callPackage ../games/xash3d/default.nix { };
+  xash3dGames = recurseIntoAttrs (callPackage ../games/xash3d/games.nix { });
+
   ### GAMES/DOOM-PORTS
 
   dhewm3 = callPackage ../games/doom-ports/dhewm3 { };
