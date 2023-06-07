From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatorm.cargoBuildHook: don't let cargo strip
Date: Wed, 07 Jun 2023 19:51:54 +0000
Message-ID: <236490.rc1222087010@nixpkgs.nixlore.dev>
In-Reply-To: <236490.rc1222012823@nixpkgs.nixlore.dev>
References: <236490@nixpkgs.nixlore.dev> <236490.rc1222012823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236490#discussion_r1222087010
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
> @@ -5,6 +5,10 @@ cargoBuildHook() {
>  
>      runHook preBuild
>  
> +    # Let stdenv handle stripping, for consistency and to not break
> +    # separateDebugInfo.
> +    export "CARGO_PROFILE_${cargoBuildType@U}_STRIP"=false

It's documented [here](https://doc.rust-lang.org/cargo/reference/config.html#environment-variables)
