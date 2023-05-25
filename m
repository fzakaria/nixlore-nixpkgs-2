From: "Jim Spoonbaker" <ellistesla.tech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft: 2.2.1441 -> 1.2.4
Date: Thu, 25 May 2023 02:01:38 +0000
Message-ID: <233909.patch.6bcd9568a111@nixpkgs.nixlore.dev>
In-Reply-To: <233909@nixpkgs.nixlore.dev>
References: <233909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233909/commits/6bcd9568a111bb90dd9f03de4e9cce0f930ca970
X-GitHub-Login: Spoonbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't seem to be any easy way to get the updated launcher, so this commit instead builds an FHSEnv for the launcher bootstrap. This does mean slightly less reproducibility, but provided new versions don't add any new dependencies, it should be fine.
---
 maintainers/maintainer-list.nix   |   5 +
 pkgs/games/minecraft/default.nix  | 154 +++++-------------------------
 pkgs/games/minecraft/update.sh    |  28 +++++-
 pkgs/games/minecraft/version.json |   1 +
 4 files changed, 55 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/games/minecraft/version.json

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ae163ca951fa..3c7c15c4dd77 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7439,6 +7439,11 @@
     githubId = 1061229;
     name = "Jiehong Ma";
   };
+  JimSpoonbaker = {
+    name = "Jim Spoonbaker";
+    github = "JimSpoonbaker";
+    githubId = 47164123;
+  };
   jirkamarsik = {
     email = "jiri.marsik89@gmail.com";
     github = "jirkamarsik";
diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index a8e883acae37..21895b930e9c 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -1,37 +1,8 @@
-{ lib, stdenv
-, fetchurl
-, nixosTests
-, copyDesktopItems
-, makeDesktopItem
-, makeWrapper
-, wrapGAppsHook
-, gobject-introspection
-, jre # old or modded versions of the game may require Java 8 (https://aur.archlinux.org/packages/minecraft-launcher/#pinned-674960)
-, xorg
-, zlib
-, nss
-, nspr
-, fontconfig
-, pango
-, cairo
-, expat
-, alsa-lib
-, cups
-, dbus
-, atk
-, gtk3-x11
-, gtk2-x11
-, gdk-pixbuf
-, glib
-, curl
-, freetype
-, libpulseaudio
-, libuuid
-, systemd
-, flite ? null
-, libXxf86vm ? null
-}:
+{ lib, nixosTests, buildFHSEnv, fetchurl, makeDesktopItem }:
 let
+  version-info = builtins.fromJSON (builtins.readFile ./version.json);
+  bootstrap = fetchurl { inherit (version-info) url hash; executable = true;}; # Main executable, downloads & updates main launcher
+
   desktopItem = makeDesktopItem {
     name = "minecraft-launcher";
     exec = "minecraft-launcher";
@@ -41,114 +12,30 @@ let
     categories = [ "Game" ];
   };
 
-  envLibPath = lib.makeLibraryPath [
-    curl
-    libpulseaudio
-    systemd
-    alsa-lib # needed for narrator
-    flite # needed for narrator
-    libXxf86vm # needed only for versions <1.13
-  ];
-
-  libPath = lib.makeLibraryPath ([
-    alsa-lib
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    pango
-    gtk3-x11
-    gtk2-x11
-    nspr
-    nss
-    stdenv.cc.cc
-    zlib
-    libuuid
-  ] ++
-  (with xorg; [
-    libX11
-    libxcb
-    libXcomposite
-    libXcursor
-    libXdamage
-    libXext
-    libXfixes
-    libXi
-    libXrandr
-    libXrender
-    libXtst
-    libXScrnSaver
-  ]));
-in
-stdenv.mkDerivation rec {
-  pname = "minecraft-launcher";
-
-  version = "2.2.1441";
-
-  src = fetchurl {
-    url = "https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_${version}.tar.gz";
-    sha256 = "03q579hvxnsh7d00j6lmfh53rixdpf33xb5zlz7659pvb9j5w0cm";
-  };
-
   icon = fetchurl {
     url = "https://launcher.mojang.com/download/minecraft-launcher.svg";
     sha256 = "0w8z21ml79kblv20wh5lz037g130pxkgs8ll9s3bi94zn2pbrhim";
   };
+in
 
-  nativeBuildInputs = [ makeWrapper wrapGAppsHook copyDesktopItems ];
-  buildInputs = [ gobject-introspection ];
-
-  sourceRoot = ".";
-
-  dontWrapGApps = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/opt
-    mv minecraft-launcher $out/opt
-
-    install -D $icon $out/share/icons/hicolor/symbolic/apps/minecraft-launcher.svg
-
-    runHook postInstall
-  '';
+buildFHSEnv {
+  name = null;
+  pname = "minecraft-launcher";
+  version = version-info.version;
+  unsharePid = false; # The launcher writes a PID-based lockfile, and has a tendacy to kill random processes if it's in a PID namespace
+  targetPkgs = pkgs: with pkgs; ([ libsecret mesa libdrm curl libpulseaudio systemd flite alsa-lib atk cairo cups dbus expat fontconfig freetype gdk-pixbuf glib pango gtk3-x11 gtk2-x11 nspr nss stdenv.cc.cc zlib libuuid ] ++ (with xorg; [ libX11 libxcb libXcomposite libXcursor libXdamage libXext libXfixes libXi libXrandr libXrender libXtst libXScrnSaver ])); # TODO: clean up; only what's needed
 
-  preFixup = ''
-    patchelf \
-      --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
-      --set-rpath '$ORIGIN/'":${libPath}" \
-      $out/opt/minecraft-launcher/minecraft-launcher
-    patchelf \
-      --set-rpath '$ORIGIN/'":${libPath}" \
-      $out/opt/minecraft-launcher/libcef.so
-    patchelf \
-      --set-rpath '$ORIGIN/'":${libPath}" \
-      $out/opt/minecraft-launcher/liblauncher.so
-  '';
+  runScript = bootstrap;
 
-  postFixup = ''
-    # Do not create `GPUCache` in current directory
-    makeWrapper $out/opt/minecraft-launcher/minecraft-launcher $out/bin/minecraft-launcher \
-      --prefix LD_LIBRARY_PATH : ${envLibPath} \
-      --prefix PATH : ${lib.makeBinPath [ jre ]} \
-      --set JAVA_HOME ${lib.getBin jre} \
-      --chdir /tmp \
-      "''${gappsWrapperArgs[@]}"
+  extraInstallCommands = ''
+    install -D ${desktopItem}/share/applications/minecraft-launcher.desktop $out/share/applications/minecraft-launcher.desktop
+    install -D ${icon} $out/share/icons/hicolor/symbolic/apps/minecraft-launcher.svg
   '';
 
-  desktopItems = [ desktopItem ];
-
   meta = with lib; {
     description = "Official launcher for Minecraft, a sandbox-building game";
     homepage = "https://minecraft.net";
-    maintainers = with maintainers; [ cpages ryantm infinisil ];
+    maintainers = with maintainers; [ cpages ryantm infinisil JimSpoonbaker ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
@@ -159,3 +46,12 @@ stdenv.mkDerivation rec {
     updateScript = ./update.sh;
   };
 }
+
+
+# TODO:
+# - only needed libraries
+#   - libsecret
+# - Don't need FHSEnv? only LD_LIBRARY_PATH?
+# - make sure nixos test passes
+# - Wayland? (launcher)
+# - enable using system libglfw? (game wayland) https://github.com/Admicos/minecraft-wayland
diff --git a/pkgs/games/minecraft/update.sh b/pkgs/games/minecraft/update.sh
index 485fb5a560f6..ba73c8ce8df2 100755
--- a/pkgs/games/minecraft/update.sh
+++ b/pkgs/games/minecraft/update.sh
@@ -1,7 +1,27 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts
+#!nix-shell -i bash -p curl jq coreutils gawk
 
-set -eu -o pipefail
+#common-updater-scripts
 
-version=$(curl -s 'https://launchermeta.mojang.com/v1/products/launcher/6f083b80d5e6fabbc4236f81d0d8f8a350c665a9/linux.json' | jq -r '."launcher-core"[0].version.name')
-update-source-version minecraft "${version}"
+set -Eeuo pipefail # TODO: -E needed?
+
+json=$(curl -s 'https://redstone-launcher.mojang.com/release/v2/products/launcher/75c4b4bddedcc2b1b10af1a720b8dc7a9a18c8d4/linux.json' | jq -r '.bootstrap')
+version=$(jq -r '.version.name' <<< $json)
+
+manifest=$(curl -s $(jq -r '.manifest.url' <<< $json))
+sha1=$(jq -r '.files."minecraft-launcher".downloads.raw.sha1' <<< $manifest)
+url=$(jq -r '.files."minecraft-launcher".downloads.raw.url' <<< $manifest)
+
+
+# Get Nar hash, because flat hash mode doesn't work for executables
+t=$(mktemp -d)
+trap "rm -r $t" EXIT # TODO: is this safe? is there some edge case where this will delete something important?
+
+curl -s $url -o $t/minecraft-launcher
+chmod +x $t/minecraft-launcher
+[ x$(sha1sum $t/minecraft-launcher | awk '{ print $1 }') = x$sha1 ] || (echo >&2 "SHA1 sum incorrect! This is bad!"; exit 1)
+
+hash=$(nix --extra-experimental-features nix-command hash path $t/minecraft-launcher)
+
+
+echo "{\"version\": \"$version\",\"url\": \"$url\",\"hash\": \"$hash\"}" > version.json
diff --git a/pkgs/games/minecraft/version.json b/pkgs/games/minecraft/version.json
new file mode 100644
index 000000000000..74ea057832a9
--- /dev/null
+++ b/pkgs/games/minecraft/version.json
@@ -0,0 +1 @@
+{"version": "1.2.4","url": "https://redstone-launcher.mojang.com/release/v2/objects/e535cca8252955f224cb97b522ca8389c4c37baf/minecraft-launcher","hash": "sha256-CnQHpT2T8Jywg2V49dg+IQwo3QkueP15+7k4+nckY3I="}
