From: "blueOkiris" <blueOkiris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Fightcade
Date: Sat, 20 Jul 2024 04:48:59 +0000
Message-ID: <253698.c2240916198@nixpkgs.nixlore.dev>
In-Reply-To: <253698@nixpkgs.nixlore.dev>
References: <253698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253698#issuecomment-2240916198
X-GitHub-Login: blueOkiris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run it from source with this shell.nix:
```
{ pkgs ? import <nixpkgs> { } }:

let
    buildLibs = with pkgs; (with xorg; [
        alsa-lib
        atk
        cairo
        cups
        dbus
        expat
        gdk-pixbuf
        glib
        gtk3
        libdrm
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
        libXScrnSaver
        libXtst
        mesa
        nss
        nspr
        pango
    ]);
in with pkgs; with xorg; mkShell {
    buildInputs = [
    ]++ buildLibs;
    shellHook = ''
        export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${lib.makeLibraryPath buildLibs}"
    '';
}
```
Haven't gotten auto-rom-download to work yet, but it's a start
