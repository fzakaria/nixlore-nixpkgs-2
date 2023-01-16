From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_gfx: propagate SDL to -dev outputs
Date: Mon, 16 Jan 2023 23:33:18 +0000
Message-ID: <211150.rc1071629536@nixpkgs.nixlore.dev>
In-Reply-To: <211150.patch.5b93a22d90d6@nixpkgs.nixlore.dev>
References: <211150@nixpkgs.nixlore.dev> <211150.patch.5b93a22d90d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211150#discussion_r1071629536
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_gfx/default.nix b/pkgs/development/libraries/SDL_gfx/default.nix
> @@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0ijljhs0v99dj6y27hc10z6qchyp8gdp4199y6jzngy6dzxlzsvw";
>    };
>  
> +  propagatedBuildInputs = [ SDL ];

```suggestion
  # SDL_gfx.pc refers to sdl.pc and some SDL_gfx headers import SDL.h
  propagatedBuildInputs = [ SDL ];
```
