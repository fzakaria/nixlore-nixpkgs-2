From: "balacij" <balacij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: stl-thumb
Date: Thu, 22 Jun 2023 17:06:22 +0000
Message-ID: <233835.c1603023136@nixpkgs.nixlore.dev>
In-Reply-To: <233835@nixpkgs.nixlore.dev>
References: <233835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233835#issuecomment-1603023136
X-GitHub-Login: balacij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it a go. `stl-thumb` compiles, but the test suite (and usage) fails with an error `Creating EventLoop multiple times is not supported`. It seems something is going awry with the `rust-windowing/winit` package usage. I'm not quite sure how to fix that unfortunately.

(the package derivation)
Note that I had to use the (current) master blob because of a `git` dependency in v0.5's released `Cargo.lock` file, which `buildRustPackage` doesn't seem to like.
```
{
  lib,
  pkgs,
  stdenv,
  fetchFromGitHub,
}:
pkgs.rustPlatform.buildRustPackage rec {
  pname = "stl-thumb";
  version = "v0.5.0-dec70d8";

  src = fetchFromGitHub {
    owner = "unlimitedbacon";
    repo = pname;
    rev = "dec70d8d8cfbb6c635ecbd8c1f3d3959ea42f5e8";
    sha256 = "sha256-xF3sl3LOno3MeLK11cP48KlkbQDIZ/7Ax17dD8DL+po=";
  };

  #   doCheck = false;

  cargoSha256 = "sha256-uaVyw3RKuzFjmVCagvzhOKMw8RiWvOG5siwUCwblpZ4=";

  meta = with lib; {
    description = "Thumbnail generator for STL files";
    homepage = "https://github.com/unlimitedbacon/stl-thumb";
    license = licenses.mit;
    maintainers = [];
  };

  buildInputs = with pkgs; [
    fontconfig
  ];

  nativeBuildInputs = with pkgs; [
    cmake
    pkg-config
  ];
}
```
