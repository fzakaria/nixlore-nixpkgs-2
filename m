From: "pyluyten" <pyluyten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `deemix-gui`
Date: Sat, 29 Mar 2025 19:28:43 +0000
Message-ID: <171111.c2764196403@nixpkgs.nixlore.dev>
In-Reply-To: <171111@nixpkgs.nixlore.dev>
References: <171111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171111#issuecomment-2764196403
X-GitHub-Login: pyluyten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still need to learn but at least with some gross copy pasting I could obtain a working program. There are many issues I know + some I do not know but I will change code later, need to read first...
```
# deemix-gui.nix

 { pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
 , lib ? pkgs.lib
 , stdenv ? pkgs.stdenv
 , fetchurl ? pkgs.fetchurl
 , appimageTools ? pkgs.appimageTools
 }:

let
  pname = "deemix";
  version = "0.1";
  
  src = ./linux-x64-latest.AppImage;

  appimageContents = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/deemix-gui.desktop -t $out/share/applications
    install -m 444 -D ${appimageContents}/deemix-gui.png -t $out/share/icons/hicolor/1024x1024/apps
  '';

  extraPkgs = pkgs: [
    pkgs.zstd
  ];

  meta = {
    description = "ça tu la mort";
    homepage = "https://gitlab.com/RemixDev/deemix-gui";
    license = lib.licenses.gpl2Only;
    platforms = lib.platforms.linux;
    mainProgram = "deemix";
  };
}
```
