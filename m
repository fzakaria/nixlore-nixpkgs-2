From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Sun, 10 Jan 2021 19:22:23 +0000
Message-ID: <108274.rc554611003@nixpkgs.nixlore.dev>
In-Reply-To: <108274.rc554597926@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev> <108274.rc554597926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#discussion_r554611003
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -81,66 +120,76 @@ let
> [...]
> +    })
> +  ];
> +
> +  postPatch = ''
> +    rm natives/natives-desktop/libs/libarc*.so
> +    rm backends/backend-sdl/libs/linux64/libsdl-arc*.so
> +
> +    cd ../Mindustry

I found an even better way: We can specify an `extraPrefix` as a parameter to `fetchpatch`, which will also make it possible to patch Arc and Mindustry at the same time.
