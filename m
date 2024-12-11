From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Wed, 11 Dec 2024 17:20:43 +0000
Message-ID: <238757.rc1880604396@nixpkgs.nixlore.dev>
In-Reply-To: <238757.rc1874570938@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.rc1874570938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1880604396
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttaenc/package.nix b/pkgs/by-name/tt/ttaenc/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ./ttaenc-inline.patch # Patch __inline used into always_inline for both GCC and clang
> +  ];
> +
> +  makeFlags = [ "INSDIR=$(out)/bin" ];
> +
> +  preBuild = ''
> +    # From the Makefile, with `-msse` removed, since we have those on by x86_64 by default.
> +    makeFlagsArray+=(CFLAGS="-Wall -O3 -fomit-frame-pointer -funroll-loops -fforce-addr -falign-functions=4")

These flags are straight from the `Makefile` of the project, so I don't really want to diverge from it. I only removed `-msse` since it's not a flag on aarch64 gcc
