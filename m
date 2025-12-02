From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Meshroom
Date: Tue, 02 Dec 2025 09:51:44 +0000
Message-ID: <94127.c3601161481@nixpkgs.nixlore.dev>
In-Reply-To: <94127@nixpkgs.nixlore.dev>
References: <94127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94127#issuecomment-3601161481
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I did package it, poorly, and it briefly worked (but now is flagged for CVEs in qt5:

```nix
# SPDX-FileCopyrightText: 2024-2025 wucke13
#
# SPDX-License-Identifier: Apache-2.0

{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  cairo,
  cups,
  e2fsprogs,
  gtk3,
  pango,
  postgresql,
  pulseaudio,
  qt5,
  speechd,
  unixODBC,
  zlib,
}:

stdenv.mkDerivation (finalAttrs: {
  name = "meshroom-bin";
  version = "2023.3.0";

  src = fetchurl {
    url = "https://github.com/alicevision/Meshroom/releases/download/v${finalAttrs.version}/Meshroom-${finalAttrs.version}-linux.tar.gz";
    hash = "sha256-krgSRjVt8/036gjh0JUZOSiXqqcwhD65/UvQWCkW05E=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    qt5.wrapQtAppsHook
  ];

  buildInputs = [
    cairo
    cups
    e2fsprogs
    gtk3
    pango
    postgresql
    pulseaudio
    qt5.qtbase
    qt5.qttools
    qt5.qtwebengine
    qt5.qtwebsockets
    qt5.qtwebview
    speechd
    stdenv.cc.libc
    unixODBC
    zlib
  ];

  installPhase = ''
    runHook preInstall
    mkdir --parent -- "$out/bin"
    mv * "$out/"
    ln --relative --symbolic -- "$out/"?eshroom* $out/bin/
    autoPatchelf $out
    runHook postInstall
  '';

  # unsure why, but the fixupPhase breaks the build
  dontFixup = true;
})
```
