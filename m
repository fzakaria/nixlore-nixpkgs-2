From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] funkin: init at unstable-2021-04-02
Date: Thu, 18 Mar 2021 23:45:03 +0000
Message-ID: <116800.patch.4f330a4043e7@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/4f330a4043e71135e61daf121d754fb2feaa2dec
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/funkin/default.nix   | 125 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |   4 +
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/games/funkin/default.nix

diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
new file mode 100644
index 000000000000..48daa09da129
--- /dev/null
+++ b/pkgs/games/funkin/default.nix
@@ -0,0 +1,125 @@
+{ stdenv, lib, fetchFromGitHub, fetchpatch
+, haxe, haxePackages, neko, makeWrapper
+, alsaLib, libpulseaudio, libGL, libX11, libXdmcp, libXext, libXi, libXinerama, libXrandr
+, xdg-utils
+}:
+
+let
+  runtimeDeps = [ alsaLib libpulseaudio libGL libX11 libXdmcp libXext libXi libXinerama libXrandr ];
+in
+stdenv.mkDerivation rec {
+  pname = "funkin";
+  version = "unstable-2021-04-02";
+
+  src = fetchFromGitHub {
+    owner = "ninjamuffin99";
+    repo = "Funkin";
+    rev = "faaf064e37d5a150d8aba451d740eeb81bd2e974";
+    sha256 = "053qbmib9nsgx63d0rcykky6284cixibrwq9rv1sqx2ghsdn78ff";
+  };
+
+  patches = [
+    # TODO remove when fix pushed
+    # Fixes Freeplay crash on master
+    (fetchpatch {
+      name = "check-if-response-result-is-actually-there.patch";
+      url = "https://github.com/ninjamuffin99/Funkin/pull/412/commits/af62bdca4d70e06ea8b383ab5c9c6b3f5d8f087b.patch";
+      sha256 = "1p9vzm7hkay8fzrd82hgrnafd0g5qi34brzv0hyjirryhni840fy";
+    })
+    # Fixes bugged version outdated version
+    (fetchpatch {
+      name = "fix-the-update-check.patch";
+      url = "https://github.com/ninjamuffin99/Funkin/pull/941/commits/996c9b6d89bf4447b1f39390bb6e8fb7d6a8c37c.patch";
+      sha256 = "1m5b47y2pbdwdk5dsvgivq8705cz95n8imdckyg3r9jazhkrvh6k";
+    })
+    # Fix link opening
+    (fetchpatch {
+      name = "Makes-the-donation-button-actually-work-on-Linux.patch";
+      url = "https://github.com/ninjamuffin99/Funkin/pull/172.patch";
+      sha256 = "1491fw52j5am5bg02v05y82njbdj1aqqdidxz36i4g6kcdy2x2iz";
+    })
+  ];
+
+  postPatch = ''
+    # Real API keys are stripped from repo for scoreboard integrity
+    cat >source/APIStuff.hx <<EOF
+    package;
+
+    class APIStuff
+    {
+      public static var API:String = "";
+      public static var EncKey:String = "";
+    }
+    EOF
+  '';
+
+  nativeBuildInputs = [ haxe neko makeWrapper ]
+  ++ (with haxePackages; [
+    hxcpp
+    hscript
+    openfl
+    lime
+    flixel
+    flixel-addons
+    flixel-ui
+    newgrounds
+    polymod
+    discord_rpc
+  ]);
+
+  buildInputs = runtimeDeps ++ [ xdg-utils ];
+
+  enableParallelBuilding = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$PWD
+    export HXCPP_COMPILE_THREADS=${if enableParallelBuilding then "$NIX_BUILD_CORES" else "1"}
+    haxelib run lime build linux -final
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib/funkin}
+    cp -R export/release/linux/bin/* $out/lib/funkin/
+    for so in $out/lib/funkin/{Funkin,lime.ndll}; do
+      $STRIP -s $so
+    done
+    wrapProgram $out/lib/funkin/Funkin \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeDeps} \
+      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --run "cd $out/lib/funkin"
+    ln -s $out/{lib/funkin,bin}/Funkin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Friday Night Funkin'";
+    longDescription = ''
+      Uh oh! Your tryin to kiss ur hot girlfriend, but her MEAN and EVIL dad is
+      trying to KILL you! He's an ex-rockstar, the only way to get to his
+      heart? The power of music...
+
+      WASD/ARROW KEYS IS CONTROLS
+
+      - and + are volume control
+
+      0 to Mute
+
+      It's basically like DDR, press arrow when arrow over other arrow.
+      And uhhh don't die.
+    '';
+    homepage = "https://ninja-muffin24.itch.io/funkin";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ OPNA2608 ];
+    # Some Haxe packages with pre-compiled binaries only work properly on x86_64 Linux.
+    # TODO Mark the affected packages as broken & rebuild their binary contents instead
+    broken = stdenv.system != "x86_64-linux";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ecdfee0fb21..f57397711736 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27640,6 +27640,10 @@ in
 
   fslint = callPackage ../applications/misc/fslint {};
 
+  funkin = callPackage ../games/funkin {
+    haxe = haxe_4_1;
+  };
+
   galaxis = callPackage ../games/galaxis { };
 
   gambatte = callPackage ../games/gambatte { };
