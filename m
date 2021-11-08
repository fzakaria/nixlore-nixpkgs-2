From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Mon, 08 Nov 2021 18:37:24 +0000
Message-ID: <144798.rc744993961@nixpkgs.nixlore.dev>
In-Reply-To: <144798.patch.36e16d6979be@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev> <144798.patch.36e16d6979be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#discussion_r744993961
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -13,56 +13,75 @@
> [...]
>  , libXt
> +, lz4
> +, recastnavigation
>  }:
>  
>  let
> -  openscenegraph_ = openscenegraph.overrideDerivation (self: {
> +  openscenegraph_openmw = (openscenegraph.override {colladaSupport = true; })

```suggestion
  openscenegraph_openmw = (openscenegraph.override { colladaSupport = true; })
```
