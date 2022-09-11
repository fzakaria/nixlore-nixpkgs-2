From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: ensure info about build.rs failures reaches the log
Date: Sun, 11 Sep 2022 14:44:07 +0000
Message-ID: <190592.rc967840100@nixpkgs.nixlore.dev>
In-Reply-To: <190592.patch.b89077c315e5@nixpkgs.nixlore.dev>
References: <190592@nixpkgs.nixlore.dev> <190592.patch.b89077c315e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190592#discussion_r967840100
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -180,7 +180,10 @@ in ''
>           export CARGO_FEATURE_$feature=1
>         done
>  
> -       target/build/${crateName}/build_script_build > target/build/${crateName}.opt
> +       # build script failures are reported to stdout rather than stderr, so we
> +       # use tee here instead of > to ensure that `nix log` contains useful
> +       # information when a failure occurs
> +       target/build/${crateName}/build_script_build | tee target/build/${crateName}.opt

Is this script snippet run with "set -o pipefail"? If it isn't, then the pipe will suppress failures.
