From: "MiscStuff839" <MiscStuff839@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo doesnt identify rust-toolchain.toml
Date: Wed, 29 Jun 2022 14:56:53 +0000
Message-ID: <179575.c1170088185@nixpkgs.nixlore.dev>
In-Reply-To: <179575@nixpkgs.nixlore.dev>
References: <179575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179575#issuecomment-1170088185
X-GitHub-Login: MiscStuff839
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also
```
{ pkgs ? import <nixpkgs> { overlays = [ (import <rust-overlay>) ]; }
}:
pkgs.stdenv.mkDerivation rec {
  pname = "ros";
  version = "0.1.0";

  buildInputs = [
    pkgs.rustc
    pkgs.cargo
    pkgs.cargo-bootimage
  ];

  src = ./.;
  outputs = { nixpkgs, rust-overlay, ... }: {
    nixosConfigurations = {
      hostname = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ({ pkgs, ... }: {
            nixpkgs.overlays = [ rust-overlay.overlay ];
            environment.systemPackages = [ pkgs.rust-bin.nightly.latest.default ];
          })
        ];
      };
    };
  };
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
Is this the correct way to integrate it/
