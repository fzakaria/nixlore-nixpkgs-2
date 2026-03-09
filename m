From: "Zombiefleischer" <Zombiefleischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Mon, 09 Mar 2026 21:28:08 +0000
Message-ID: <253034.c4027034153@nixpkgs.nixlore.dev>
In-Reply-To: <253034@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#issuecomment-4027034153
X-GitHub-Login: Zombiefleischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`DISCLAIMER: I got to this point using ChatGPT. I don't know much about the advanced stuff of nix and packaging stuff. Please adapt/change as you see fit.`

Time to revive this PR! I got Dungeondraft up and running with the following code:
package.nix
```nix
{
  lib,
  stdenv,
  requireFile,
  dpkg,
  autoPatchelfHook,
  makeWrapper,
  zenity,
  zlib,
  krb5,
  libxrandr,
  libxi,
  libxinerama,
  libxcursor,
  libx11,
  libxext,
  libxrender,
  libxtst,
  libGL,
  alsa-lib,
  pulseaudio,
}: let
  runtimeLibs = [
    libxcursor
    libxinerama
    libxrandr
    libx11
    libxi
    libxext
    libxrender
    libxtst
    libGL
    alsa-lib
    pulseaudio
    zlib
    krb5
  ];

  libPath = lib.makeLibraryPath runtimeLibs;
in
  stdenv.mkDerivation rec {
    pname = "dungeondraft";
    version = "1.2.0.1";

    src = requireFile {
      name = "Dungeondraft-${version}-Linux64.deb";
      url = "https://dungeondraft.net/";
      hash = "sha256-UvvUCQ1RkhwBPMet/zD0JjI7DPbF4ixzOX85Fi3v/BE=";
    };

    nativeBuildInputs = [
      dpkg
      autoPatchelfHook
      makeWrapper
    ];

    buildInputs = runtimeLibs;

    runtimeDependencies = runtimeLibs;

    dontConfigure = true;
    dontBuild = true;

    unpackPhase = ''
      runHook preUnpack
      dpkg-deb -x "$src" .
      runHook postUnpack
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/bin"
      cp -R usr/share opt "$out/"

      substituteInPlace \
        "$out/share/applications/Dungeondraft.desktop" \
        --replace /opt/ "$out/opt/"

      makeWrapper "$out/opt/Dungeondraft/Dungeondraft.x86_64" "$out/bin/dungeondraft" \
        --prefix PATH : "${lib.makeBinPath [zenity]}" \
        --prefix LD_LIBRARY_PATH : "${libPath}"

      ln -s "$out/bin/dungeondraft" "$out/bin/Dungeondraft.x86_64"

      runHook postInstall
    '';

    meta = {
      homepage = "https://dungeondraft.net/";
      description = "Mapmaking tool for Tabletop Roleplaying Games, designed for battlemap scale";
      license = lib.licenses.unfree;
      platforms = ["x86_64-linux"];
      sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
      mainProgram = "dungeondraft";
    };
  }
```
