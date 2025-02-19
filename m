From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Room Arranger
Date: Wed, 19 Feb 2025 11:27:11 +0000
Message-ID: <209735.c2668359658@nixpkgs.nixlore.dev>
In-Reply-To: <209735@nixpkgs.nixlore.dev>
References: <209735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209735#issuecomment-2668359658
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have started working on this. it's my first attempt at packaging for nixpkgs though, and i could use some help. there are some issues about the Qt versions that i don't fully understand (never used it), and i might obfuscate the problem even further with my tinkering. so this is where i'm at:

i _believe_ that Room Arranger 10.0.1 was packaged with Qt 6.8.2. this version is not yet up with nixpkgs. the app archive ships with pre-compiled Qt binaries (which we cannot use due to dynamic linking - _right_?), so my idea was to remove these. please have a look at my current code:

```
# default.nix
let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
  pkgs = import nixpkgs {
    config = { };
    overlays = [ ];
  };
in
{
  roomarranger = pkgs.callPackage ./package.nix { };
}
```

```
# package.nix
{
  at-spi2-atk,
  autoPatchelfHook,
  cairo,
  cups,
  fetchurl,
  gdk-pixbuf,
  gtk3,
  lib,
  libGL,
  qt6,
  stdenv,
  xorg,
}:

stdenv.mkDerivation rec {
  pname = "roomarranger";
  version = "10.0.1";

  dontStrip = true;

  src = fetchurl {
    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1001-linux64.tar.gz";
    sha256 = "OwJSOfyTQinVKzrJftpFa5NN1kGweBezedpL2aE4LbE=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    stdenv.cc.cc.lib
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    at-spi2-atk
    cairo
    cups
    gdk-pixbuf
    gtk3
    libGL
    qt6.qt3d
    qt6.qtbase
    qt6.qtwayland
    xorg.libX11
    xorg.libxcb
    xorg.xcbutilimage
    xorg.xcbutilkeysyms
    xorg.xcbutilrenderutil
  ];

  unpackPhase = "tar -xzf $src";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib $out/bin
    cp -r rooarr-setup/rooarr-bin/* $out/lib/

    # Remove bundled Qt libraries
    rm -f $out/lib/libQt6*.so*

    # Create a wrapper script to set LD_LIBRARY_PATH correctly
    makeWrapper $out/lib/RoomArranger $out/bin/roomarranger \
    --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}

    runHook postInstall
  '';

  meta = {
    description = "Room Arranger - 3D room planning software";
    homepage = "https://www.roomarranger.com/";
    license = lib.licenses.unfree;
    platforms = lib.platforms.linux;
  };
}
```

building via `NIXPKGS_ALLOW_UNFREE=1 nix-build -A roomarranger` works. but when i try to run Room Arranger:
```
❯ ./result/bin/roomarranger                                          
/nix/store/wn192sb5anr5yjxs25xq759vgyqx3jsz-roomarranger-10.0.1/lib/RoomArranger: /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6Core.so.6: version `Qt_6.8' not found (required by /nix/store/wn192sb5anr5yjxs25xq759vgyqx3jsz-roomarranger-10.0.1/lib/RoomArranger)

❯ ldd ./result/lib/RoomArranger | grep Qt                            
./result/lib/RoomArranger: /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6Core.so.6: version `Qt_6.8' not found (required by ./result/lib/RoomArranger)
        libQt6Svg.so.6 => /nix/store/asawim4b8sb0dxndxywln4fhxc7w9cpa-qtsvg-6.7.2/lib/libQt6Svg.so.6 (0x00007f09b9bb7000)
        libQt6OpenGLWidgets.so.6 => /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6OpenGLWidgets.so.6 (0x00007f09b9ba8000)
        libQt6PrintSupport.so.6 => /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6PrintSupport.so.6 (0x00007f09b9584000)
        libQt6Widgets.so.6 => /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6Widgets.so.6 (0x00007f09b8c00000)
        libQt6Gui.so.6 => /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6Gui.so.6 (0x00007f09b8200000)
        libQt6Network.so.6 => /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6Network.so.6 (0x00007f09b800b000)
        libQt6Core.so.6 => /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6Core.so.6 (0x00007f09b7800000)
        libQt6OpenGL.so.6 => /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6OpenGL.so.6 (0x00007f09b8b57000)
        libQt6DBus.so.6 => /nix/store/jz42kg5j7i4nkk968nsqxp8mcfsxg2j8-qtbase-6.7.2/lib/libQt6DBus.so.6 (0x00007f09b7333000)
```

is the solution to wait until `Qt_6.8` is the upstream version of nixpkgs? or how can we proceed here? i'm really thankful for help, i'd like to understand these things better...
