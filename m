From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] multimc-bin: init at 0.6.14
Date: Sat, 08 Jan 2022 08:53:54 +0000
Message-ID: <153967.patch.9979775291f2@nixpkgs.nixlore.dev>
In-Reply-To: <153967@nixpkgs.nixlore.dev>
References: <153967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153967/commits/9979775291f213d199fffcbc4e4800af1361f7a9
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/multimc/binary.nix   | 92 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/games/multimc/binary.nix

diff --git a/pkgs/games/multimc/binary.nix b/pkgs/games/multimc/binary.nix
new file mode 100644
index 000000000000..2a60b2cc45f7
--- /dev/null
+++ b/pkgs/games/multimc/binary.nix
@@ -0,0 +1,92 @@
+{ lib
+, mkDerivation
+, fetchzip
+, fetchurl
+, makeDesktopItem
+, autoPatchelfHook
+, makeWrapper
+, jdk
+, zlib
+, xorg
+, libpulseaudio
+, qtbase
+, libGL
+}:
+
+let
+  gameLibraryPath = with xorg; lib.makeLibraryPath [
+    libX11
+    libXext
+    libXcursor
+    libXrandr
+    libXxf86vm
+    libpulseaudio
+    libGL
+  ];
+
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/MultiMC/Launcher/0.6.14/launcher/package/ubuntu/multimc/opt/multimc/icon.svg";
+    sha256 = "sha256-p4q3XXU8IOmYmScj+WgUNR3OCBfX2/bOuIux1PH1G9Y=";
+  };
+in
+
+mkDerivation rec {
+  pname = "multimc-bin";
+  version = "0.6.14";
+
+  src = fetchzip {
+    url = "https://files.multimc.org/downloads/mmc-stable-lin64.tar.gz";
+    sha256 = "sha256-m4N5wLiSpNbSQ7nl3C8NSx3vO5LJtOg6WM1mqAVVaJA=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+  buildInputs = [ qtbase zlib ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  desktopItem = makeDesktopItem {
+    name = "multimc";
+    exec = "multimc";
+    icon = "multimc";
+    desktopName = "MultiMC";
+    genericName = "Minecraft Launcher";
+    comment = meta.description;
+    categories = "Game;";
+    extraEntries = ''
+      Keywords=game;Minecraft;
+    '';
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/multimc $out/share/{applications,pixmaps} $out/bin
+    cp -a bin/* $out/lib/multimc
+
+    wrapProgram $out/lib/multimc/MultiMC \
+      --set GAME_LIBRARY_PATH ${gameLibraryPath} \
+      --set PATH ${lib.makeBinPath [ xorg.xrandr jdk ]} \
+      --set LAUNCHER_DIR $XDG_DATA_HOME/.local/share/multimc \
+      --add-flags '-d "''${XDG_DATA_HOME-$HOME/.local/.share}/multimc"'
+    ln -s $out/lib/multimc/MultiMC $out/bin/multimc
+
+    install -Dm644 ${desktopItem}/share/applications/multimc.desktop -t $out/share/applications
+    install -Dm644 ${icon} -t $out/share/pixmaps
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://multimc.org/";
+    description = "A free, open source launcher for Minecraft (Binary Package)";
+    longDescription = ''
+      Allows you to have multiple, separate instances of
+      Minecraft (each with their own mods, texture packs, saves, etc)
+      and helps you manage them and their associated options with a simple interface.
+    '';
+    platforms = platforms.linux;
+    license = licenses.asl20;
+    hydraPlatforms = [];
+    maintainers = with maintainers; [ cleverca22 starcraft66 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 730df49ba6b9..e921bfdb8c2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30697,6 +30697,7 @@ with pkgs;
   moon-buggy = callPackage ../games/moon-buggy {};
 
   multimc = libsForQt5.callPackage ../games/multimc { };
+  multimc-bin = libsForQt5.callPackage ../games/multimc/binary.nix { };
 
   inherit (callPackages ../games/minetest {
     inherit (darwin) libiconv;
