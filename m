From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scarab Hollow Knight mod installer
Date: Wed, 09 Mar 2022 13:15:49 +0000
Message-ID: <162865.c1062910305@nixpkgs.nixlore.dev>
In-Reply-To: <162865@nixpkgs.nixlore.dev>
References: <162865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162865#issuecomment-1062910305
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `icu` provides `libicu.so` in it's `dev` output. What they refer in the issue is that installing libraries in nixos is different from other systems in that you cannot simply add it with `nix-env` and expect things to work, the binary you run should have the library added manually in their `rpath` or `LD_LIBRARY_PATH` in order to find it.

`steam-run` should work since `icu` is part of the packages that are added in the steamFHS:
https://github.com/NixOS/nixpkgs/blob/683b9050a2c776e3773f6eb81857dc6be81158b4/pkgs/games/steam/fhsenv.nix#L101

Maybe you need to install `steam-run` along with steam? I am not sure why it doesn't work for you.

Putting `steam-run` aside, I have made this, which should work:

```nix
{ lib
, stdenv
, fetchzip
, autoPatchelfHook

, glib
, fontconfig

, icu
, libX11
, libICE
, libSM
, wrapGAppsHook
, gtk3
, gsettings-desktop-schemas
}:

stdenv.mkDerivation rec {
  pname = "scarab";
  version = "1.10.0.0";

  src = fetchzip {
    stripRoot = false;
    url = "https://github.com/fifty-six/Scarab/releases/download/v${version}/linux.zip";
    sha256 = "sha256-mzDJebGz5bRrBzdW9QTwUVsEsiL23XnOqoHJGunyc3U=";
  };

  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook ];

  buildInputs = [ glib fontconfig ];
  runtimeDependencies = [ icu libX11 libICE libSM gtk3 gsettings-desktop-schemas ];

  # Stripping breaks the binary
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 Scarab $out/bin/Scarab
    install -Dm755 libHarfBuzzSharp.so $out/lib/libHarfBuzzSharp.so
    install -Dm755 libSkiaSharp.so $out/lib/libSkiaSharp.so

    runHook postInstall
  '';

  preFixup = ''
    patchelf \
      --add-needed libHarfBuzzSharp.so \
      --add-needed libSkiaSharp.so \
      $out/bin/Scarab
  '';
}
```

I have been able to run the executable with this, but since I don't have Hollow Knight I cannot get past selecting the game folder, so I cannot be sure it works properly. Feel free to try it and modify it to your needs.
