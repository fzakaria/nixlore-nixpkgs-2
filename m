From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Thu, 27 Jul 2023 20:27:38 +0000
Message-ID: <226771.c1654523331@nixpkgs.nixlore.dev>
In-Reply-To: <226771@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#issuecomment-1654523331
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@loco-choco I've use [`nix-init`](https://github.com/nix-community/nix-init) (`nix run nixpkgs#nix-init -- -u https://github.com/Bwc9876/ow-mod-man`) to generate the nix file for this program, here it is:
```nix
{ lib
, rustPlatform
, fetchFromGitHub
, pkg-config
, wrapGAppsHook
, atk
, cairo
, gdk-pixbuf
, glib
, gtk3
, openssl
, pango
, webkitgtk
, zstd
, stdenv
, darwin
}:

rustPlatform.buildRustPackage rec {
  pname = "ow-mod-man";
  version = "0.9.0";

  src = fetchFromGitHub {
    owner = "Bwc9876";
    repo = "ow-mod-man";
    rev = "gui_v${version}";
    hash = "sha256-Qk2SHbnDLDYwlVGBvjuwEbuOFz2B19xAbZO2vEsMaHs=";
  };

  cargoLock = {
    lockFile = ./Cargo.lock;
    outputHashes = {
      "tauri-plugin-window-state-0.1.0" = "sha256-M6uGcf4UWAU+494wAK/r2ta1c3IZ07iaURLwJJR9F3U=";
    };
  };

  nativeBuildInputs = [
    pkg-config
    wrapGAppsHook
  ];

  buildInputs = [
    atk
    cairo
    gdk-pixbuf
    glib
    gtk3
    openssl
    pango
    webkitgtk
    zstd
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.AppKit
    darwin.apple_sdk.frameworks.CoreFoundation
    darwin.apple_sdk.frameworks.CoreGraphics
    darwin.apple_sdk.frameworks.Foundation
    darwin.apple_sdk.frameworks.Security
  ];

  env = {
    ZSTD_SYS_USE_PKG_CONFIG = true;
  };

  meta = with lib; {
    description = "The mod manager for the Outer Wilds Mod Loader";
    homepage = "https://github.com/Bwc9876/ow-mod-man";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ ];
  };
}
```
Can you compare and try it with yours ? I have the feeling that it might fix the compilation on Darwin platforms.
