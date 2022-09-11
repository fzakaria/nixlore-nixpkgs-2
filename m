From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: ensure info about build.rs failures reaches the log
Date: Sun, 11 Sep 2022 22:24:03 +0000
Message-ID: <190592.rc967896601@nixpkgs.nixlore.dev>
In-Reply-To: <190592.rc967840100@nixpkgs.nixlore.dev>
References: <190592@nixpkgs.nixlore.dev> <190592.rc967840100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190592#discussion_r967896601
X-GitHub-Login: ghost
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

Thank you for noticing that.  How embarrassing.  What I wrote would have silently omitted features when the build script fails.
