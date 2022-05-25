From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srb2,srb2kart: init
Date: Wed, 25 May 2022 13:59:19 +0000
Message-ID: <170295.rc881690407@nixpkgs.nixlore.dev>
In-Reply-To: <170295.rc868412248@nixpkgs.nixlore.dev>
References: <170295@nixpkgs.nixlore.dev> <170295.rc868412248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170295#discussion_r881690407
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    ./dont-install-assets.patch
> +  ];
> +
> +  postPatch = ''
> +    # '#include "SDL_thing.h"' -> '#include <SDL2/SDL_thing.h>'
> +    grep -Zlr '#include \+"SDL' src | xargs -0 sed -ie \
> +      's@#include \+"SDL\(_[a-zA-Z]\+\)\?.h"@#include <SDL2/SDL\1.h>@'
> +    sed -ie 's@<SDL.h>@<SDL2/SDL.h>@' src/sdl/i_threads.c

If I use -E I can remove backslashes from the sed expression: `s@#include +"SDL(_[a-zA-Z]+)?.h"@#include <SDL2/SDL\1.h>@`

Or I could make it less strict: `s@#include +"SDL(.*).h"@#include <SDL2/SDL\1.h>@`

Would one of those be fine?
