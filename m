From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] crawl: 0.29 -> 0.30.1
Date: Fri, 04 Aug 2023 20:20:25 +0000
Message-ID: <245227.rc1284817417@nixpkgs.nixlore.dev>
In-Reply-To: <245227.patch.bd64e7a6e277@nixpkgs.nixlore.dev>
References: <245227@nixpkgs.nixlore.dev> <245227.patch.bd64e7a6e277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245227#discussion_r1284817417
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,77 +1,118 @@
> [...]
> -                   ]
> -                ));
> +  buildInputs = [ lua5_1 ncurses sqlite zlib ]
> +    ++ (with python3.pkgs; [ pyyaml ])
> +    ++ lib.optionals tileMode [ freetype libGL libGLU libpng SDL2 SDL2_image  ]
> +    ++ lib.optional enableSound SDL2_mixer
> +    ++ (lib.optionals stdenv.isDarwin (
> +    assert (lib.assertMsg (darwin != null) "Must have darwin frameworks available for darwin builds");

```suggestion
```
