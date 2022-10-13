From: "koenw" <koenw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Thu, 13 Oct 2022 14:36:42 +0000
Message-ID: <141050.rc994731088@nixpkgs.nixlore.dev>
In-Reply-To: <141050.rc994697661@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.rc994697661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r994731088
X-GitHub-Login: koenw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -935,33 +935,34 @@ rec {
> [...]
> -          )"
> -
> +          paths |
> +            jq -sR '
> +              rtrimstr("\n") | split("\n")
> +                | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
> +                | map(select(length > 0))
> +            ' \

You're totally right... lesson learned!

> Maybe it has to be a new comment on a line that's from the latest state?

This did make the intention more clear, thanks :)

I've since included this change in the cumulative/squashed commit and updated the branch.
