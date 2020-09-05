From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Sat, 05 Sep 2020 19:30:44 +0000
Message-ID: <95194.rc483980680@nixpkgs.nixlore.dev>
In-Reply-To: <95194.rc483980200@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev> <95194.rc483980200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#discussion_r483980680
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -92,14 +110,32 @@ if [[ ${NIXOS_CONFIG:0:1} != / ]]; then
> [...]
>      exit 1
>  fi
>  
>  # A place to drop temporary stuff.
> -tmpdir="$(mktemp -d -p $mountPoint)"
> -trap "rm -rf $tmpdir" EXIT
> +tmpdir="$(mktemp -d -p "$mountPoint")"
> +trap 'rm -rf $tmpdir' EXIT

The second argument to `trap` is evaluated as a shell command, so it will expand the value of `tmpdir` that's in scope when the trap runs (and submit it to word splitting and globbing, for lack of double quotes).
The correct quoting would be
```suggestion
trap 'rm -rf "$tmpdir"' EXIT
```
