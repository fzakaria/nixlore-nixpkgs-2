From: "Ch4s3r" <Ch4s3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker Desktop
Date: Wed, 24 Apr 2024 21:52:34 +0000
Message-ID: <228972.c2075909047@nixpkgs.nixlore.dev>
In-Reply-To: <228972@nixpkgs.nixlore.dev>
References: <228972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228972#issuecomment-2075909047
X-GitHub-Login: Ch4s3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a simple setup working, the new 7zz versions supports extracting the dmg file and with this you can install it then.
The 7zz is not updated upstream so I built it myself for now.

`docker-desktop/default.nix`
```nix
{ pkgs ? import <nixpkgs> { } }:
pkgs.stdenv.mkDerivation {
  name = "docker-desktop";
  src = pkgs.fetchurl {
    url = "https://desktop.docker.com/mac/main/arm64/Docker.dmg";
    hash = "sha256-u+pYDL2lkjPGIKJY5KJzaeBNUGhzWgh7jhNiLV5p/NU=";
  };
  nativeBuildInputs = with pkgs; [ fd (callPackage ../7zz { }) ];
  unpackPhase = ''
    7zz x $src  || true
  '';
  installPhase = ''
    mkdir -p $out/Applications
    export APP_PATH=$(fd -t d ".app" -1)
    cp -a  "$APP_PATH" $out/Applications
  '';
}
```
`7zz/default.nix`
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.stdenv.mkDerivation {
  name = "7zz";
  src = pkgs.fetchurl {
    url = "https://www.7-zip.org/a/7z2403-mac.tar.xz";
    hash = "sha256-7YSOhvp0j59JMR6v3bii7fquAUVy8MXMoOfDUpnz/kI=";
  };
  sourceRoot = ".";
  installPhase = ''
    mkdir -p $out/bin
    cp -a 7zz $out/bin
  '';
}
```
The same approach also works for other applications installed via dmg/pkg.
See my list of custom nixpkgs https://github.com/Ch4s3r/nixpkgs
