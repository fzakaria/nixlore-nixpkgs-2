From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Thu, 22 Dec 2022 18:40:06 +0000
Message-ID: <206915.rc1055753507@nixpkgs.nixlore.dev>
In-Reply-To: <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1055753507
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/get-env.sh.nix b/pkgs/stdenv/generic/get-env.sh.nix
> @@ -0,0 +1,136 @@
> [...]
> +  set -e
> +  if [ -e .attrs.sh ]; then source .attrs.sh; fi
> +
> +  export IN_NIX_SHELL=impure
> +  export dontAddDisableDepTrack=1
> +
> +  if [[ -n $stdenv ]]; then
> +      source $stdenv/setup

This also reminds me that this doesn't actually make it be in sync with `mkDerivation`, because that sources `$stdenv/setup` separately [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default-builder.sh#L1)

Ideally we should have a tight integration with `mkDerivation` and its phases, which seems pretty hard, but maybe doable since we're in nixpkgs now.
