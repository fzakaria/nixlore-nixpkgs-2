From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Sat, 09 Oct 2021 21:33:01 +0000
Message-ID: <141050.rc725539501@nixpkgs.nixlore.dev>
In-Reply-To: <141050.rc725478432@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.rc725478432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r725539501
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -935,33 +921,61 @@ rec {
> [...]
> -          )"
> +          paths |
> +            jq -sR '
> +              rtrimstr("\n") | split("\n")
> +                | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
> +                | map(select(length > 0))
> +            ' \
> +              --argjson maxLayers "$availableLayers" | tee $out

:+1:

Maybe I'm old fashioned though, still being used to the scrolling logs on the command line.
