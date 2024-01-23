From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Tue, 23 Jan 2024 16:53:17 +0000
Message-ID: <239384.c1906498068@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1906498068
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reduced this down to a [small repo](https://github.com/cpick/wezterm-build-error/tree/5277dbaec2f9214481da945e36bf353ae453aa2c) that reproduces the error.  It essentially boils down to:

flake.nix:
```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/4471857c0a4a8a0ffc7bdbeaf1b998746ce12a82";
  };

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-darwin;
    in {

      packages.x86_64-darwin.default = pkgs.darwin.apple_sdk_11_0.callPackage (
        { rustPlatform, perl, System }:
        rustPlatform.buildRustPackage {
          name = "wezterm-build-error";
          src = ./.;
          cargoLock = { lockFile = ./Cargo.lock; };
          nativeBuildInputs = [ perl ];
          buildInputs = [ System ];
        }
      ) {
        inherit (pkgs.darwin.apple_sdk_11_0.frameworks) System;
      };

    };
}
```

Cargo.toml:
```toml
[package]
name = "wezterm-build-error"
version = "0.1.0"
edition = "2021"

[dependencies]
openssl = { version = "0.10", features=["vendored"] }
git2 = { version = "0.16", default-features = false, features = ["https"] }
```

* The openssl crate's "vendored" feature seems to be needed to get its openssl-sys dependency to build.
* The git2 crate's "https" features appears to be needed to trigger this issue's stransport.c build failure.  **My hunch is that this is because it causes git2's libgit2-sys dependency to itself also depend on the openssl-sys crate.**

I based this off of the 4471857c0a4a nixpkgs commit somewhat arbitrarily as the current nixpkgs-unstable branch when I started looking into the issue.

I'm new to Nix so it's been a bit slow-going to get to this point.  I wanted to share my progress in case this causes someone else to immediately understand the underlying issue.
