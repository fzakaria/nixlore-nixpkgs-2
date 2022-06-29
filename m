From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo doesnt identify rust-toolchain.toml
Date: Wed, 29 Jun 2022 14:57:46 +0000
Message-ID: <179575.c1170089153@nixpkgs.nixlore.dev>
In-Reply-To: <179575@nixpkgs.nixlore.dev>
References: <179575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179575#issuecomment-1170089153
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more like
```nix
{
  pkgs ? import <nixpkgs> { overlays = [ rust-overlay ]; },
  rust-overlay ? import (builtins.fetchTarball "https://github.com/oxalica/rust-overlay/archive/master.tar.gz")
}:
let
  toolchain = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;
in
pkgs.stdenv.mkDerivation rec {
  pname = "ros";
  version = "0.1.0";

  nativeBuildInputs = [
    toolchain
    pkgs.cargo-bootimage
  ];

  src = ./.;
  PATH = "$PATH:~/.cargo/bin";
  CARGO_MANIFEST_DIR = ./.;
  outputHash = "23ebe1a4b801802ab62c8a024cfb6cff89b9e06dab15fc094b05547fc67755db";
  outputHashAlgo = "sha256";
  outputHashMode = "flat";

  configurePhase = ''
  '';

  buildPhase = ''
    cargo bootimage --release
  '';

  installPhase = ''
    mkdir -p $out/bin
    mv /target/x86_64-ros/release/bootimage-ros.bin $out/bin
  '';
}
```
