From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Thu, 22 Dec 2022 18:37:17 +0000
Message-ID: <206915.rc1055751585@nixpkgs.nixlore.dev>
In-Reply-To: <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1055751585
X-GitHub-Login: infinisil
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

But also, I have barely any clue what this shell script even does. Do we really need everything it does or is this complexity justified? It should have a lot more comments.
