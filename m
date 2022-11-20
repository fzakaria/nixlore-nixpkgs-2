From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Sun, 20 Nov 2022 14:29:45 +0000
Message-ID: <196333.rc1027299664@nixpkgs.nixlore.dev>
In-Reply-To: <196333.rc996622891@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev> <196333.rc996622891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333#discussion_r1027299664
X-GitHub-Login: Ericson2314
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

It's a small amount of code, but changing it is mass rebuild. So I think about the "mass rebuild" costs of these sorts of things too.

The rebuild could be indirect from changing the `toRustTarget` stuff too.
