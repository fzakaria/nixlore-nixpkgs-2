From: "Th3Whit3Wolf" <Th3Whit3Wolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Dim
Date: Sun, 24 Oct 2021 11:33:29 +0000
Message-ID: <142736.c950307637@nixpkgs.nixlore.dev>
In-Reply-To: <142736@nixpkgs.nixlore.dev>
References: <142736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142736#issuecomment-950307637
X-GitHub-Login: Th3Whit3Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it is at all useful but I have been trying (failing) to make a flake for this.

So far I have

```nix
{

  inputs = {
    flake-compat = {
      url = "github:edolstra/flake-compat";
      flake = false;
    };
    nixpkgs.url = "nixpkgs/release-21.05";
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
        rust-stable = pkgs.rust-bin.stable."1.54.0".default.override {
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
          nativeBuildInputs = with pkgs; [ pkg-config ];
          root = ./.;
        };

        # nix develop
        devShell = pkgs.devshell.mkShell {
          name = "dim";
          commands = [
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
            rust-stable
            rust-analyzer
            
            pkg-config
            cargo-whatfeatures

            libva
            libva.dev
            libva-utils
            ffmpeg
            openssl
            openssl.dev
            harfbuzz
            fontconfig
            fribidi
            libtheora
            libvorbis
            libdrm
            libdrm.dev
            sqlite
            sqlite-web
            yarn
            nodePackages.npm

          ];
          env = [
            { name = "RUST_SRC_PATH"; eval = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}"; }
            { name = "PKG_CONFIG_PATH"; eval = "${pkgs.openssl.dev}/lib/pkgconfig:${pkgs.libva.dev}/lib/pkgconfig:${pkgs.libva}/lib/pkgconfig"; }
          ];
        };
      });
}
```

But I get

```shell
error occurred: Command "cc" "-O0" "-ffunction-sections" "-fdata-sections" "-fPIC" "-g" "-fno-omit-frame-pointer" "-m64" "-I" "vendor/common" "-Wall" "-Wextra" "-DHAVE_VA_DRM" "-o" "/home/doc/Code/dim/target/debug/build/libva-sys-a15064c969e0c59a/out/vendor/common/va_display.o" "-c" "vendor/common/va_display.c" with args "cc" did not execute successfully (status code exit status: 1).
```
