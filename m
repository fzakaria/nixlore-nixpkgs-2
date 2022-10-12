From: "koenw" <koenw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Wed, 12 Oct 2022 21:55:53 +0000
Message-ID: <141050.rc993929157@nixpkgs.nixlore.dev>
In-Reply-To: <141050.rc725540920@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.rc725540920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r993929157
X-GitHub-Login: koenw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -935,33 +930,39 @@ rec {
> [...]
> -          )"
> +          paths |
> +            jq -sR '
> +              rtrimstr("\n") | split("\n")
> +                | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
> +                | map(select(length > 0))
> +            ' \
> +              --argjson maxLayers "$availableLayers" > store_layers.json

I'm sorry, it's unclear to me from the way GitHub displays this diff what exactly it is you're suggesting (except perhaps changing a random space into a \t but I doubt it). However it seems it can be directly applied by GitHub so feel free.
