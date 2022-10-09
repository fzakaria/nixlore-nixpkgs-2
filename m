From: "schokotets" <schokotets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Sun, 09 Oct 2022 16:48:51 +0000
Message-ID: <179323.c1272582253@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1272582253
X-GitHub-Login: schokotets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get the new minecraft client to run.

These are the steps I took:
1. Launched the bootstrapper from
2. zipped up the files in `~/.minecraft/launcher`
3. used them as a replacement for the `.tar.gz` archive in the `default.nix` file.
4. run nix-build with my modified default.nix [1]

Here, I tried to run the `bin/minecraft-launcher` wrapper script, yet the started application tried to update the game, because of the following: "Current executable is not in game directory, update and run game directory version".

My workaround was to copy the files in `$out/opt/minecraft-launcher` to the `~/.minecraft/launcher` directory and wrap the executable there, as follows:

5.  `rm ~/.minecraft/treatment_tags.json` (this is needed every time I run the game — else it tries to update the client again)
6. `rm -rf ~/.minecraft/launcher`
7. `cp -r $out/opt/minecraft-launcher/ ~/.minecraft/launcher`
8. use `makeWrapper` to wrap `~/.minecraft/launcher/minecraft-launcher` in e.g. `minecraft-launcher-wrapper`
9. launch `minecraft-launcher-wrapper`
10. log in to mojang/microsoft account
11. edit the game profile to change the java version to `/nix/store/5grvkxkdn1wa8qzrli5nv3bbl54nk10s-openjdk-17.0.3+7/bin/java` (from [jdk17_headless](https://search.nixos.org/packages?channel=22.05&show=jdk17_headless&from=0&size=50&sort=relevance&type=packages&query=openjdk)
12. launch the game

I'm aware that this is a somewhat hacky solution, yet as I'm unexperienced in nix packaging, I hope someone else can take the info and update the package accordingly. Would be much appreciated :)

1:
```nix
let pkgs = import <nixpkgs> {};
in pkgs.callPackage (
{ lib, stdenv
, at-spi2-core
, at-spi2-atk
, libsecret
, libdrm
, mesa
, fetchurl
, nixosTests
, copyDesktopItems
, makeDesktopItem
, makeWrapper
, wrapGAppsHook
, gobject-introspection
, jre # old or modded versions of the game may require Java 8 (https://aur.archlinux.org/packages/minecraft-launcher/#pinned-674960)
, xorg
, zlib
, nss
, nspr
, fontconfig
, pango
, cairo
, expat
, alsa-lib
, cups
, dbus
, atk
, gtk3-x11
, gtk2-x11
, gdk-pixbuf
, glib
, curl
, freetype
, libpulseaudio
, libuuid
, systemd
, flite ? null
, libXxf86vm ? null
}:
let
  desktopItem = makeDesktopItem {
    name = "minecraft-launcher";
    exec = "minecraft-launcher";
    icon = "minecraft-launcher";
    comment = "Official launcher for Minecraft, a sandbox-building game";
    desktopName = "Minecraft Launcher";
    categories = [ "Game" ];
  };

  envLibPath = lib.makeLibraryPath [
    curl
    libpulseaudio
    systemd
    alsa-lib # needed for narrator
    flite # needed for narrator
    libXxf86vm # needed only for versions <1.13
  ];

  libPath = lib.makeLibraryPath ([
    alsa-lib
    at-spi2-core
    at-spi2-atk
    atk
    cairo
    cups
    curl
    dbus
    expat
    fontconfig
    freetype
    gdk-pixbuf
    glib
    libsecret
    libdrm
    mesa
    pango
    gtk3-x11
    gtk2-x11
    nspr
    nss
    stdenv.cc.cc
    zlib
    libuuid
  ] ++
  (with xorg; [
    libX11
    libxcb
    libXcomposite
    libXcursor
    libXdamage
    libXext
    libXfixes
    libXi
    libXrandr
    libXrender
    libXtst
    libXScrnSaver
  ]));
in
stdenv.mkDerivation rec {
  pname = "minecraft-launcher";

  version = "2.2.1441-2";

  src = fetchurl {
    url = "http://localhost:8000/minecraft-launcher.tar.gz";
    sha256 = "27e1d10333b4ff5aabef04fe0c61d53368db5e699f3d80621b9c4b55c5d4d465";
  };

  icon = fetchurl {
    url = "https://launcher.mojang.com/download/minecraft-launcher.svg";
    sha256 = "0w8z21ml79kblv20wh5lz037g130pxkgs8ll9s3bi94zn2pbrhim";
  };

  nativeBuildInputs = [ makeWrapper wrapGAppsHook copyDesktopItems ];
  buildInputs = [ gobject-introspection ];

  sourceRoot = ".";

  dontWrapGApps = true;
  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/opt
    mv minecraft-launcher $out/opt

    install -D $icon $out/share/icons/hicolor/symbolic/apps/minecraft-launcher.svg

    runHook postInstall
  '';

  preFixup = ''
    patchelf \
      --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
      --set-rpath '$ORIGIN/'":${libPath}" \
      $out/opt/minecraft-launcher/chrome-sandbox
    patchelf \
      --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
      --set-rpath '$ORIGIN/'":${libPath}" \
      $out/opt/minecraft-launcher/minecraft-launcher
    patchelf \
      --set-rpath '$ORIGIN/'":${libPath}" \
      $out/opt/minecraft-launcher/libcef.so
    patchelf \
      --set-rpath '$ORIGIN/'":${libPath}" \
      $out/opt/minecraft-launcher/liblauncher.so
  '';

  postFixup = ''
    # Do not create `GPUCache` in current directory
    makeWrapper $out/opt/minecraft-launcher/minecraft-launcher $out/bin/minecraft-launcher \
      --prefix LD_LIBRARY_PATH : ${envLibPath} \
      --prefix PATH : ${lib.makeBinPath [ jre ]} \
      --set JAVA_HOME ${lib.getBin jre} \
      --chdir /tmp \
      "''${gappsWrapperArgs[@]}"
  '';

  desktopItems = [ desktopItem ];

  meta = with lib; {
    description = "Official launcher for Minecraft, a sandbox-building game";
    homepage = "https://minecraft.net";
    maintainers = with maintainers; [ cpages ryantm infinisil ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    license = licenses.unfree;
    platforms = [ "x86_64-linux" ];
  };

  passthru = {
    tests = { inherit (nixosTests) minecraft; };
    updateScript = ./update.sh;
  };
}) {}
```
