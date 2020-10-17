From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Sat, 17 Oct 2020 13:08:35 +0000
Message-ID: <95542.rc506941689@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc506889129@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc506889129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r506941689
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -74,6 +117,15 @@ pkgs.rustPlatform.buildRustPackage {
> [...]
> +This is useful to avoid rebuilding Rust tools, since they are actually target
> +agnostic and don't need to be rebuilt. But in the future, we should always
> +build the Rust tools and standard library crates separately so there is no
> +reason not to take the `stdenv.hostPlatform.rustc`-modifying approach, and the
> +ad-hoc escape hatch to `buildRustPackage` can be removed.
> +
> +Note that currently custom targets aren't compiled with `std`, so `cargo test`
> +will fail. This can be ignored by adding `doCheck = false;` to your derivation.

It refers to the checkPhase of buildRustPackage, where `cargo test` fails to run on users' code:

```
λ nix-shell . -A rustPackageWithCustomSysroot
$ cargo build # success
$ cargo test  # error
```
