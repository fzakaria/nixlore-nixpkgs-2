From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Thu, 24 Nov 2022 23:39:10 +0000
Message-ID: <198311.rc1031912662@nixpkgs.nixlore.dev>
In-Reply-To: <198311.patch.bd5a9a3903ff@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev> <198311.patch.bd5a9a3903ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#discussion_r1031912662
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -68,15 +68,37 @@ in {
> [...]
> +        # won't pass a -C linker= argument to rustc.  This will make rustc
> +        # try to use its default value of "cc", which won't be available
> +        # when cross-compiling.
> +        #
> +        # [1]: https://github.com/rust-lang/compiler-team/issues/422
> +        cargoConfig = ''
> +          [host]
>            "linker" = "${ccForBuild}"

This is a bit of a necropost, but this looks like a bug: `ccForHost` is used for the target, and `ccForBuild` is used for the host side.
