From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Sat, 05 Sep 2020 19:24:53 +0000
Message-ID: <95194.rc483980200@nixpkgs.nixlore.dev>
In-Reply-To: <95194.patch.b03c5061789a@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev> <95194.patch.b03c5061789a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#discussion_r483980200
X-GitHub-Login: worldofpeace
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

won't this hardquoting make it literally `$tmpdir`?
```suggestion
trap "rm -rf $tmpdir" EXIT
```
