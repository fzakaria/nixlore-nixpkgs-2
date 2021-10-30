From: "Th3Whit3Wolf" <Th3Whit3Wolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Dim
Date: Sat, 30 Oct 2021 18:40:45 +0000
Message-ID: <142736.c955575471@nixpkgs.nixlore.dev>
In-Reply-To: <142736@nixpkgs.nixlore.dev>
References: <142736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142736#issuecomment-955575471
X-GitHub-Login: Th3Whit3Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gotten it to work.

Steps to reproduce:

1. run `git clone https://github.com/Dusk-Labs/dim && cd dim`
2. create a `flake.nix` with the content below
3. run `nix develop`
4. run `mkdir utils && ln -s $(whereis ffmpeg | awk '{print $2}') utils/ffmpeg && ln -s $(whereis ffprobe | awk '{print $2}') utils/ffprobe`
5. run `build-ui`
6. run `run`

```nix
# flake.nix
{
  inputs = {
    flake-compat = {
      url = "github:edolstra/flake-compat";
      flake = false;
    };
    nixpkgs.url = "nixpkgs/nixpkgs-unstable";
    utils.url = "github:numtide/flake-utils";
    rust-overlay.url = "github:oxalica/rust-overlay";
    naersk.url = "github:nix-community/naersk";
    devshell.url = "github:numtide/devshell";
  };

  outputs = { self, utils, rust-overlay, devshell, nixpkgs, naersk, flake-compat, ... }:
    utils.lib.eachDefaultSystem (system:
      let
        inherit (naersk.lib.${system}) buildPackage;
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ devshell.overlay rust-overlay.overlay ];
        };
        rust-stable = pkgs.rust-bin.nightly."2021-10-15".default.override {
          extensions = [
            "cargo"
            "clippy"
            "rust-docs"
            "rust-src"
            "rust-std"
            "rustc"
            "rustfmt"
          ];
        };
        lib = nixpkgs.lib;
        naersk-lib = (naersk.lib."${system}".override {
          cargo = rust-stable;
          rustc = rust-stable;
        });
      in
      {

        # nix build
        defaultPackage = buildPackage {
          pname = "dim";
          nativeBuildInputs = with pkgs; [ 
            pkg-config 
            libdrm
            libdrm.dev
            libva
            libva.dev
            libva-utils
            libva-vdpau-driver
            fribidi
            libtheora
            libvorbis
            ffmpeg-full
            openssl
            openssl.dev
            harfbuzz
            wayland
          ];
          root = ./.;
        };

        # nix develop
        devShell = pkgs.devshell.mkShell {
          name = "dim";

          # Custom scripts. Also easy to use them in CI/CD
          commands = [
            {
              name = "show";
              category = "flake tools";
              help = "Show flake outputs";
              command = "nix flake show";
            }
            {
              name = "fmt";
              category = "flake tools";
              help = "Format all Rust and Nix files.";
              command = "rustfmt --edition 2018 $(fd --glob '*.rs') && nixpkgs-fmt $(fd --glob '*.nix')";
            }
            {
              name = "build";
              category = "dim";
              help = "Build dim";
              command = "cargo build";
            }
            {
              name = "build-ui";
              category = "dim";
              help = "Build dim's UI";
              command = "yarn --cwd $PRJ_ROOT/ui/ && yarn --cwd $PRJ_ROOT/ui/ build";
            }
            {
              name = "run";
              category = "dim";
              help = "Run dim";
              command = "cargo run";
            }
            {
              name = "test";
              category = "dim";
              help = "Run test for dim";
              command = "cargo test";
            }
          ];

          packages = with pkgs;[ 
            nixpkgs-fmt
            rust-stable
            rust-analyzer
            cargo-whatfeatures
            pkg-config
            gccStdenv
            gcc
            libdrm
            libdrm.dev
            libva
            libva.dev
            libva-utils
            libGL
            openssl
            openssl.dev
            harfbuzz
            fontconfig
            fribidi
            libtheora
            libvorbis
            sqlx-cli
            sqlite
            sqlite-web
            yarn
            nodePackages.npm
            ffmpeg-full
          ];
          env = [
            { name = "RUST_SRC_PATH"; eval = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}"; }
            { name = "PKG_CONFIG_PATH"; eval = "${pkgs.openssl.dev}/lib/pkgconfig:${pkgs.libva.dev}/lib/pkgconfig"; }
            { name = "C_INCLUDE_PATH"; eval = "${pkgs.libva.dev}/include";}
            { name = "LD_LIBRARY_PATH"; eval = "$LD_LIBRARY_PATH:${lib.makeLibraryPath ( with pkgs; [ glib gcc libva libva.dev libdrm libdrm.dev  ])}"; }
            { name = "LIBRARY_PATH"; eval = "$DEVSHELL_DIR/lib"; }
          ];
        };
      });
}
```
