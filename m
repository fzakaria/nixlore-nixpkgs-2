From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: show output of build.rs on failure
Date: Wed, 12 Oct 2022 10:56:48 +0000
Message-ID: <187563.rc993307059@nixpkgs.nixlore.dev>
In-Reply-To: <187563.patch.5662bc0f4a10@nixpkgs.nixlore.dev>
References: <187563@nixpkgs.nixlore.dev> <187563.patch.5662bc0f4a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187563#discussion_r993307059
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -180,7 +180,7 @@ in ''
>           export CARGO_FEATURE_$feature=1
>         done
>  
> -       target/build/${crateName}/build_script_build > target/build/${crateName}.opt
> +       target/build/${crateName}/build_script_build > target/build/${crateName}.opt || (cat target/build/${crateName}.opt && exit 1)

I can't find a similar example somewhere else, but could we add some context to that output? Something like: `echo "build.rs failure output:" && cat ...`?

It's useful to show this, but knowing where it came from would be even better. :+1: otherwise
