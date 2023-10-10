From: "seghers" <seghers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lightburn_1.2.01_=E2=86=92_1.4.00?=
Date: Tue, 10 Oct 2023 22:14:55 +0000
Message-ID: <229515.c1756342816@nixpkgs.nixlore.dev>
In-Reply-To: <229515@nixpkgs.nixlore.dev>
References: <229515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229515#issuecomment-1756342816
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameswood They released an appimage. I got it working.
``` nix
{ appimageTools
, fetchurl
, lib
,
}:
appimageTools.wrapType2 rec {
  pname = "LightBurn";
  version = "1.4.03";

  src = fetchurl {
    url = "https://drive.google.com/uc?export=download&id=1IBNrRLF0GdVEngPqT3bb-UbqdBYEYAjd";
    sha256 = "sha256:1514rgmrn5fgdshgg8xpf1rg8w1dm2zb24zppg3hbwb5xbibir16";
  };

  extraInstallCommands =
    let
      appimageContents = appimageTools.extractType2 { inherit pname version src; };
    in
    ''
        	mv $out/bin/${pname}-${version} $out/bin/${pname}
          install -m 444 -D ${appimageContents}/default.desktop $out/share/applications/LightBurn.desktop
          substituteInPlace $out/share/applications/LightBurn.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
          install -m 444 -D ${appimageContents}/LightBurn.png \
      		$out/share/icons/hicolor/512x512/apps/LightBurn.png
    '';

  meta = {
    description = "Layout, editing, and control software for your laser cutter";
    homepage = "https://lightburnsoftware.com/";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
  };
}
```
I'm not sure this is the correct way to package it, but it's currently working.
