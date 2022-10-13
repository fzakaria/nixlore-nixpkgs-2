From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Thu, 13 Oct 2022 14:09:30 +0000
Message-ID: <141050.rc994696533@nixpkgs.nixlore.dev>
In-Reply-To: <141050.rc725540920@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.rc725540920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r994696533
X-GitHub-Login: roberth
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

It's just the two spaces I think.

> can be directly applied by GitHub

Yet, it doesn't give me the button to apply it. Let me try another (same) suggestion:

```suggestion
            jq -sR '
              rtrimstr("\n") | split("\n")
                | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
                | map(select(length > 0))
              ' \
              --argjson maxLayers "$availableLayers" > store_layers.json
```
