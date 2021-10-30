From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: find nested packages in git repositories
Date: Sat, 30 Oct 2021 12:23:16 +0000
Message-ID: <142699.rc739647068@nixpkgs.nixlore.dev>
In-Reply-To: <142699.patch.b2aa19efe7ff@nixpkgs.nixlore.dev>
References: <142699@nixpkgs.nixlore.dev> <142699.patch.b2aa19efe7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142699#discussion_r739647068
X-GitHub-Login: danieldk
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

This is a nice improvement, somehow I missed this case when implementing `importCargoLock`.

What is the search order in Cargo? I'd think that in such cases a breadth-first would be preferred (higher in the tree is better). Also, with a breadth first search, this could be combined with the earlier `cargo metadata` call.

tl;dr: do you know what the traversal order in Cargo is? We probably want to do the same.
