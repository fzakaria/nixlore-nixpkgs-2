From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 16:05:29 +0000
Message-ID: <209870.rc1103828287@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093789321@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093789321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103828287
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
> @@ -3,7 +3,8 @@
>  # derivation and not easily collide with other builds.
>  # We also truncate the hash so that it cannot cause reference cycles.
>  NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -frandom-seed=$(
> -    outbase="${out##*/}"
> +    randSeed=${NIX_OUTPATH_USED_AS_RANDOM_SEED:-$out}
> +    outbase="${randSeed##*/}"

https://github.com/NixOS/nixpkgs/pull/216016
