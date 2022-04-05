From: "JakDar" <JakDar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: enable native wayland support with NIXOS_OZONE_WL
Date: Tue, 05 Apr 2022 12:33:57 +0000
Message-ID: <162811.c1088648991@nixpkgs.nixlore.dev>
In-Reply-To: <162811@nixpkgs.nixlore.dev>
References: <162811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162811#issuecomment-1088648991
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me on non-NixOS with just `wayland` added to `rpath` in derivation (as in this PR). Probably could double check later if works on my NixOS machine too.

Personally, as a workaround for not having this PR merged, I use wrapper for `nixpkgs` brave that adds wayland support:
```nix
{ pkgs }:
let
  rpath = with pkgs; with pkgs.xorg; lib.makeLibraryPath [
    alsa-lib
    at-spi2-atk
    at-spi2-core
    atk
    cairo
    cups
    dbus
    expat
    fontconfig
    freetype
    gdk-pixbuf
    glib
    gtk3
    libdrm
    libpulseaudio
    libX11
    libxkbcommon
    libXScrnSaver
    libXcomposite
    libXcursor
    libXdamage
    libXext
    libXfixes
    libXi
    libXrandr
    libXrender
    libxshmfence
    libXtst
    libuuid
    mesa
    nspr
    nss
    pango
    pipewire
    udev
    xdg-utils
    xorg.libxcb
    zlib
    wayland
  ];
  commandLineArgs = "";
in
pkgs.brave.overrideAttrs (old: rec {

  installPhase = ''
    runHook preInstall

    mkdir -p $out $out/bin

    cp -R usr/share $out
    cp -R opt/ $out/opt

    export BINARYWRAPPER=$out/opt/brave.com/brave/brave-browser

    # Fix path to bash in $BINARYWRAPPER
    substituteInPlace $BINARYWRAPPER \
        --replace /bin/bash ${pkgs.stdenv.shell}

    ln -sf $BINARYWRAPPER $out/bin/brave

    for exe in $out/opt/brave.com/brave/{brave,chrome_crashpad_handler}; do
    patchelf \
        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
        --set-rpath "${rpath}" $exe
    done

    # Fix paths
    substituteInPlace $out/share/applications/brave-browser.desktop \
        --replace /usr/bin/brave-browser-stable $out/bin/brave
    substituteInPlace $out/share/gnome-control-center/default-apps/brave-browser.xml \
        --replace /opt/brave.com $out/opt/brave.com
    substituteInPlace $out/share/menu/brave-browser.menu \
        --replace /opt/brave.com $out/opt/brave.com
    substituteInPlace $out/opt/brave.com/brave/default-app-block \
        --replace /opt/brave.com $out/opt/brave.com

    # Correct icons location
    icon_sizes=("16" "22" "24" "32" "48" "64" "128" "256")

    for icon in ''${icon_sizes[*]}
    do
        mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
        ln -s $out/opt/brave.com/brave/product_logo_$icon.png $out/share/icons/hicolor/$icon\x$icon/apps/brave-browser.png
    done

    # Replace xdg-settings and xdg-mime
    ln -sf ${pkgs.xdg-utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
    ln -sf ${pkgs.xdg-utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime

    runHook postInstall
  '';

  preFixup = ''
    # Add command line args to wrapGApp.
    gappsWrapperArgs+=(--add-flags ${pkgs.lib.escapeShellArg commandLineArgs})
    gappsWrapperArgs+=(--add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}")
  '';
}
)
```
