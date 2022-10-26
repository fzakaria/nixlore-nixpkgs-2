From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Wed, 26 Oct 2022 23:00:08 +0000
Message-ID: <196333.rc1006257447@nixpkgs.nixlore.dev>
In-Reply-To: <196333.rc996622891@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev> <196333.rc996622891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333#discussion_r1006257447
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

And what's the justification for letting `PKG_CONFIG_FOR_BUILD` be set here but not the pkg-config-rs environment variables?

`PKG_CONFIG_FOR_BUILD` doesn't come from the pkg-config package either, at least as far as I can tell.  It's an autoconf/Meson/etc thing, so if we were to treat it as you're suggesting we do the pkg-config-rs variables, we'd have to move it into some other setup hook too.
