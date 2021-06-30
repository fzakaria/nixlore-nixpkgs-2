From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 04:10:41 +0000
Message-ID: <127736.rc661115978@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc661055548@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc661055548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661115978
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -629,7 +647,7 @@ export NIX_INDENT_MAKE=1
> 
>  if [ -z "${NIX_BUILD_CORES:-}" ]; then
>    NIX_BUILD_CORES="1"
> -elif [ "$NIX_BUILD_CORES" -le 0 ]; then
> +elif (( "$NIX_BUILD_CORES" <= 0 )); then

The "recommended" way to do arithmetic is with ((...)) or with $((...)).
The `-le` construct only works with single square brackets, with double you should be able to use `<=`.
I would like to stick to the "blessed" way, I'm happy to hear other opinions if people have any.
