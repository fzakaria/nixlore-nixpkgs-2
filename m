From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Fri, 23 Dec 2022 00:15:06 +0000
Message-ID: <206915.rc1055944982@nixpkgs.nixlore.dev>
In-Reply-To: <206915.rc1055751585@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.rc1055751585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1055944982
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/get-env.sh.nix b/pkgs/stdenv/generic/get-env.sh.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  if [[ -n $stdenv ]]; then
> +      source $stdenv/setup
> +  fi
> +
> +  # Better to use compgen, but stdenv bash doesn't have it.
> +  __vars="$(declare -p)"
> +  __functions="$(declare -F)"

Well actually it looks like we can pull it from nix master:
https://github.com/NixOS/nix/blob/master/src/nix/get-env.sh

The version in my local tree still has this in a header, but this copy wouldn't require any IFD.
