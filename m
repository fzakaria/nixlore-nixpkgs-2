From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Mon, 17 Oct 2022 05:22:39 +0000
Message-ID: <196333.rc996622891@nixpkgs.nixlore.dev>
In-Reply-To: <196333.patch.bb8e17d9447f@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev> <196333.patch.bb8e17d9447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333#discussion_r996622891
X-GitHub-Login: yu-re-ka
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

I can't really approve of this rust-specific thing being added in all derivations that use pkg-config, even non-rust ones. I also don't disapprove, but for a quick merge you could move this change out of this PR and let me review only the cargo stuff (with that `PKG_CONFIG_` variable being set just like in rustc).
