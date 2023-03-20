From: "kelszo" <kelszo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Vuescan
Date: Mon, 20 Mar 2023 10:55:10 +0000
Message-ID: <217996.c1476011005@nixpkgs.nixlore.dev>
In-Reply-To: <217996@nixpkgs.nixlore.dev>
References: <217996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217996#issuecomment-1476011005
X-GitHub-Login: kelszo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amnnku, sorry about that. I had made some changes to include a desktop item. 

Two things:
1. You will have to frequently update the hash due to the author updating the package on the same URL.
2. Once your license expires, and you don't plan on updating it, download the latest version that your license supports and replace `src = ...` with `src = ./vuex64.tgz`.

Here is the full package you can use:
```nixos
{ lib, stdenv, fetchurl, gnutar, autoPatchelfHook, glibc, gtk2, xorg, libgudev
, makeDesktopItem }:
let
  pname = "vuescan";
  version = "9.7";
  desktopItem = makeDesktopItem {
    name = "VueScan";
    desktopName = "VueScan";
    genericName = "Scanning Program";
    comment = "Scanning Program";
    icon = "vuescan";
    terminal = false;
    type = "Application";
    startupNotify = true;
    categories = [ "Graphics" "Utility" ];
    keywords = [ "scan" "scanner" ];

    exec = "vuescan";
  };
in stdenv.mkDerivation rec {
  name = "${pname}-${version}";

   src = fetchurl {
     url = "https://www.hamrick.com/files/vuex6497.tgz";
     hash = "sha256-jIpYBBOi7JnlT79iaV/dz9coS3Vq1sxkKdlEqQ768Fo=";
   };

  # Stripping breaks the program
  dontStrip = true;

  nativeBuildInputs = [ gnutar autoPatchelfHook ];

  buildInputs = [ glibc gtk2 xorg.libSM libgudev ];

  unpackPhase = ''
    tar xfz $src
  '';

  installPhase = ''
    install -m755 -D VueScan/vuescan $out/bin/vuescan

    mkdir -p $out/share/icons/hicolor/scalable/apps/
    cp VueScan/vuescan.svg $out/share/icons/hicolor/scalable/apps/vuescan.svg 

    mkdir -p $out/lib/udev/rules.d/
    cp VueScan/vuescan.rul $out/lib/udev/rules.d/60-vuescan.rules

    mkdir -p $out/share/applications/
    ln -s ${desktopItem}/share/applications/* $out/share/applications
  '';
}
```
