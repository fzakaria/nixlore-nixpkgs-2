From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Sat, 13 Apr 2024 22:43:21 +0000
Message-ID: <233509.c2053783495@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-2053783495
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my `default.nix`:
```nix
{ stdenv, fetchurl, pkgs }:

stdenv.mkDerivation rec {
  name = "tabby";
  src = fetchurl {
    url = "https://github.com/Eugeny/tabby/releases/download/v1.0.207/tabby-1.0.207-linux-x64.deb";
    hash = "sha256-PTTkL3+mYb7KM8fDUmgCuAF2lU88fYOstGWp/O5WZas=";
  };

  nativeBuildInputs = with pkgs; [
    dpkg
    autoPatchelfHook
  ];

  unpackPhase = ''
    runHook preUnpack

    dpkg -x $src .

    runHook postUnpack
  '';

  buildInputs = with pkgs; [
    glib
    glibc
    nss
    nspr
    atk
    cups
    dbus
    libdrm
    gtk3
    pango
    cairo
    xorg.libX11
    xorg.libXcomposite
    xorg.libXdamage
    xorg.libXext
    xorg.libXfixes
    xorg.libXrandr
    libxkbcommon
    mesa
    expat
    xorg.libxcb
    alsaLib
    libGL
    libsecret
    musl
  ];

  postInstall = ''
    mkdir -p $out/{usr,opt}
    cp -r opt $out
    cp -r usr $out
  '';
}
```
Except when running `tabby` I get this error: `Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory`
