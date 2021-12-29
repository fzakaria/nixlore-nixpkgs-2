From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perseus-cli: init at 0.3.0
Date: Wed, 29 Dec 2021 20:49:37 +0000
Message-ID: <152595.c1002771560@nixpkgs.nixlore.dev>
In-Reply-To: <152595@nixpkgs.nixlore.dev>
References: <152595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152595#issuecomment-1002771560
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, there's no way to customize Nixpkgs' Rust toolchain (`pkgs.rustc`, `pkgs.cargo`, etc.), so you have to use third-party overlays like [fenix](https://github.com/nix-community/fenix) or [oxalica/rust-overlay](https://github.com/oxalica/rust-overlay). Alternatively, you can install `rustup` and let _it_ manage your rust toolchain, but it's not very "Nix-y."

I have a `flake.nix` like this using `fenix`:
```nix
{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";

    nixpkgs.url = "nixpkgs/nixos-unstable";
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, flake-utils, fenix }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        rust = with fenix.packages.${system}; rec {
          wasm = targets.wasm32-unknown-unknown.latest;
          native = latest;
          dev.toolchain = combine [ wasm.toolchain native.toolchain rust-analyzer ];
        };
      in
      {
        devShell = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            # Rust
            rust.dev.toolchain
            wasm-pack
          ];
        };
      }
    );
}
```
