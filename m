From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Sun, 13 Nov 2022 11:31:31 +0000
Message-ID: <196333.rc1020886540@nixpkgs.nixlore.dev>
In-Reply-To: <196333.rc996622891@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev> <196333.rc996622891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333#discussion_r1020886540
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/pkg-config-wrapper/setup-hook.sh b/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
> @@ -25,5 +25,11 @@ addEnvHooks "$targetOffset" pkgConfigWrapper_addPkgConfigPath
>  
>  export PKG_CONFIG${role_post}=@targetPrefix@@baseBinName@
>  
> +# The Rust pkg-config crate does not support prefixed pkg-config executables[1],
> +# but it does support checking these idiosyncratic PKG_CONFIG_${TRIPLE}
> +# environment variables.
> +# [1]: https://github.com/rust-lang/pkg-config-rs/issues/53
> +export PKG_CONFIG_@rustTarget@=@targetPrefix@@baseBinName@

I think this is premature.  There are two conventions, and for each one it's setting a single environment variable.  "Paying for what you use" doesn't make sense when the cost is negligible.
