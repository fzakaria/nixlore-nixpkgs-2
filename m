From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: stl-thumb
Date: Sun, 27 Aug 2023 08:15:19 +0000
Message-ID: <233835.c1694602840@nixpkgs.nixlore.dev>
In-Reply-To: <233835@nixpkgs.nixlore.dev>
References: <233835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233835#issuecomment-1694602840
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still ran into the same "Creating EventLoop multiple..." errors:

stl-thumb
```
{
  lib,
  pkgs,
  stdenv,
  fetchFromGitHub,
  libX11,
  libXcursor,
  libXrandr,
  libXi
}:
pkgs.rustPlatform.buildRustPackage rec {
  pname = "stl-thumb";
  version = "v0.5.0-dec70d8";

  src = /home/tom/t7/stl-thumb;
  src2 = fetchFromGitHub {
    owner = "unlimitedbacon";
    repo = pname;
    rev = "dec70d8d8cfbb6c635ecbd8c1f3d3959ea42f5e8";
    sha256 = "sha256-xF3sl3LOno3MeLK11cP48KlkbQDIZ/7Ax17dD8DL+po=";
  };

  doCheck = false;

  cargoSha256 = "sha256-1sQzMyrzy43l5MJxqg9ihUpp0rskuIXndTnh230wO6Q=";
  postInstall = ''
    mkdir $out/include
    cp libstl_thumb.h $out/include
    mkdir -p $out/thumbnailers
    mkdir -p $out/mime/packages
    cp stl-thumb.thumbnailer $out/thumbnailers/stl-thumb.thumbnailer
    cp stl-thumb-mime.xml $out/mime/packages/stl-thumb-mime.xml
  '';

  meta = with lib; {
    description = "Thumbnail generator for STL files";
    homepage = "https://github.com/unlimitedbacon/stl-thumb";
    license = licenses.mit;
    maintainers = [];
  };
  buildInputs = with pkgs; [
    fontconfig
    libX11
  ];
  propagatedBuildInputs = [
    libXcursor
    libXrandr
    libXi
  ];
  nativeBuildInputs = with pkgs; [
    cmake
    pkg-config
  ];
}
```
stl-thumb-kde
```
{
  libsForQt5,
  stl-thumb,
  dolphin
}:
libsForQt5.callPackage
({
  stdenv,
  fetchFromGitHub,
  cmake,
  extra-cmake-modules,
  qtbase,
  wrapQtAppsHook,
  kio,
}:
stdenv.mkDerivation {
  name = "stl-thumb-kde";
  src = fetchFromGitHub {
    owner = "unlimitedbacon";
    repo = "stl-thumb-kde";
    rev = "79abfa5210386a3d9997ac8c9131b81aba4a94d0";
    hash = "sha256-cj3DVJ2s9x9whsRkbAiZzM58qtHfS+vHg7ieZeHPez4=";
  };
  nativeBuildInputs = [cmake extra-cmake-modules wrapQtAppsHook ]; 
  buildInputs = [ qtbase kio stl-thumb ];
  postInstall = ''
    mkdir -p $out/bin
    ln -s ${dolphin}/bin/dolphin $out/bin/dolphin
  '';
}) {}
```
