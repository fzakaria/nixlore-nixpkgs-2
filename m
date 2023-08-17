From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to cross-compile with buildRustPackage from macOS fails.
Date: Thu, 17 Aug 2023 13:47:26 +0000
Message-ID: <249679.c1682319469@nixpkgs.nixlore.dev>
In-Reply-To: <249679@nixpkgs.nixlore.dev>
References: <249679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249679#issuecomment-1682319469
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since [this section](https://github.com/NixOS/nixpkgs/blob/4fc53b59aecbc25c0e173163d60155f8fca14bfd/doc/languages-frameworks/rust.section.md#cross-compilation) mentions that the rust compiler does not actually have to be built for cross compiling, I tried a different approach:
>
> ```nix
> {pkgs ? import <nixpkgs> {}}: let
>   buildRustPackage = pkgs.rustPlatform.buildRustPackage;
> in
>   buildRustPackage {
>     pname = "test";
>     name = "test";
>     src = ./.;
>     cargoLock = {lockFile = ./Cargo.lock;};
>     target = "x86_64-unknown-linux-gnu";
>   }
> ```
>
> Using this method the build _is_ successful, but it results in a macOS binary rather than a cross compiled binary. This is because cargo is still run with `--target aarch64-apple-darwin`

This doesn't work because `buildRustPackage` doesn't look at the `target` option, but instead always uses the target based on its `stdenv`. If you prefer to not use nixpkgs's cross compilation, using [fenix](https://github.com/nix-community/fenix) with [naersk](https://github.com/nix-community/naersk) or [crane](https://github.com/ipetkov/crane) could be helpful (fenix's readme has an example of cross compilation with naersk).
