From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Tue, 14 Feb 2023 22:22:35 +0000
Message-ID: <215728.rc1106442004@nixpkgs.nixlore.dev>
In-Reply-To: <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.patch.50c361e06484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1106442004
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    hash = "sha256-8VpBPtFMSDr5Al72ckRxHjoM4vOCzMl52MlEYyG+MSs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  outputs = [ "bin" "lib" "dev" "out" ];
> +
> +  cmakeFlags = [
> +    # Triangle has unclear licensing situation

it's very clearly "unfree" in our context

https://github.com/BrunoLevy/geogram/wiki/ThirdParty#geometry

> [triangle (optional)](https://www.cs.cmu.edu/~quake/triangle.html), license: "Although Triangle is freely available, it is copyrighted by the author and may not be sold or included in commercial products without a license" 2D constrained Delaunay tiangulation.

Can you make it optional and when enabled, add "unfree" license to the package?

Not sure if it's worth this effort tho.
```suggestion
    # Triangle has unfree license, see https://www.cs.cmu.edu/~quake/triangle.html
```
