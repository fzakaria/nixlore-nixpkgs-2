From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: set CARGO_FEATURE_* when running the build script
Date: Mon, 15 Jun 2020 12:23:20 +0000
Message-ID: <90193.rc440137087@nixpkgs.nixlore.dev>
In-Reply-To: <90193.rc440129905@nixpkgs.nixlore.dev>
References: <90193@nixpkgs.nixlore.dev> <90193.rc440129905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90193#discussion_r440137087
X-GitHub-Login: nagisa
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

Value is hardcoded to 1 in cargo 

https://github.com/rust-lang/cargo/blob/c719a05a81339ec6626965871fb93dcc6be8c14c/src/cargo/core/compiler/custom_build.rs#L213-L215
