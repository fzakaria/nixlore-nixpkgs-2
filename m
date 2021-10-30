From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: find nested packages in git repositories
Date: Sat, 30 Oct 2021 13:00:27 +0000
Message-ID: <142699.rc739652095@nixpkgs.nixlore.dev>
In-Reply-To: <142699.rc739647068@nixpkgs.nixlore.dev>
References: <142699@nixpkgs.nixlore.dev> <142699.rc739647068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142699#discussion_r739652095
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -125,20 +125,31 @@ let
> [...]
> +        # If the target package is in a workspace, or if it's the top-level
> +        # crate, we should find the crate path using `cargo metadata`.
> +        crateCargoTOML=$(${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path $tree/Cargo.toml | \
> +          ${jq}/bin/jq -r '.packages[] | select(.name == "${pkg.name}") | .manifest_path')
> +
> +        # If the repository is not a workspace the package might be in a subdirectory.
> +        if [[ -z $crateCargoTOML ]]; then
> +          for manifest in $(find $tree -name "Cargo.toml"); do

`cargo metadata` uses the [provided workspace member globs](https://github.com/rust-lang/cargo/blob/94ca096afbf25f670e76e07dca754fcfe27134be/src/cargo/core/workspace.rs#L1603-L1629) in the order they were given with the [globs expanding in alphabetical order](https://docs.rs/glob/0.3.0/glob/fn.glob.html).

since we are dealing with the case where the workspace members do not contain the desired crate, we can't viably use `cargo metadata` as an implementation guide. i don't have a strong opinion on the `find` order. both are predictable in knowing which crate will be found first in case there are multiple crates with the same name in the tree.
