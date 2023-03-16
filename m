From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Thu, 16 Mar 2023 00:05:33 +0000
Message-ID: <198311.rc1137904596@nixpkgs.nixlore.dev>
In-Reply-To: <198311.rc1031912662@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev> <198311.rc1031912662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#discussion_r1137904596
X-GitHub-Login: alyssais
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

It's not.  What Rust calls "host" is what we call "build", and what Rust calls "target" is what we call "host".
