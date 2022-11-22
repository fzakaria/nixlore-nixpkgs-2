From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Tue, 22 Nov 2022 09:25:04 +0000
Message-ID: <196333.rc1029074585@nixpkgs.nixlore.dev>
In-Reply-To: <196333.rc996622891@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev> <196333.rc996622891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333#discussion_r1029074585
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

That would be an extremely rare change to make, especially for the limited set of architectures we actually build for.  We do full rebuilds every couple of weeks anyway, so I don't think it's at all worth optimising for avoidance of mass-rebuilds in infrastructural stuff like this.  Indeed, avoiding mass rebuilds is how we end up with unnecessary conditionals making maintenance more complicated forever, because it avoided mass rebuilds once.  And Rust is so widely used that any change to it is going to cause huge rebuilds anyway, regardless of whether it affects pkg-config.
