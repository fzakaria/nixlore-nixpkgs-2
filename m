From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: set CARGO_FEATURE_* when running the build script
Date: Mon, 15 Jun 2020 14:22:20 +0000
Message-ID: <90193.rc440212211@nixpkgs.nixlore.dev>
In-Reply-To: <90193.rc440129905@nixpkgs.nixlore.dev>
References: <90193@nixpkgs.nixlore.dev> <90193.rc440129905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90193#discussion_r440212211
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -161,14 +165,24 @@ in ''
> [...]
>       mkdir -p $OUT_DIR
> -     target/build/${crateName}/build_script_build > target/build/${crateName}.opt
> +
> +     (
> +       # Features should be set as environment variable for build scripts:
> +       # https://doc.rust-lang.org/cargo/reference/environment-variables.html#environment-variables-cargo-sets-for-build-scripts
> +       for feature in ${envFeatures}; do
> +         export CARGO_FEATURE_$feature=1

Currently features with spaces seem to fail in other places. Once a feature contains a space, it is also incorrectly passed to rustc and already fails when compiling the build script.

I guess supporting features with spaces would be better to handle in a separate PR.
