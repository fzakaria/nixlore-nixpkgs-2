From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Mon, 28 Nov 2022 23:26:45 +0000
Message-ID: <203499.rc1034151789@nixpkgs.nixlore.dev>
In-Reply-To: <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034151789
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -463,4 +463,59 @@ rec {
> [...]
> +  #
> +  # This accelerates a Haskell package build by building the package
> +  # "incrementally", meaning that a "full" rebuild is only done once every
> +  # interval and all rebuilds in between are "incremental", meaning that each
> +  # incremental build reuses the `dist` directory from the last full rebuild.
> +  #
> +  # This only works for packages that use `git` for their source.
> +  incremental = { interval }: pkg:

Could you give one or two examples of what sorts of values the `interval` argument should take in the above comment?
