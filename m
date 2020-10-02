From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crispy-doom: upgrade 5.8.0 -> 5.9.2 + add manpages
Date: Fri, 02 Oct 2020 22:05:17 +0000
Message-ID: <95996.rc499069180@nixpkgs.nixlore.dev>
In-Reply-To: <95996.patch.e507c77a7d84@nixpkgs.nixlore.dev>
References: <95996@nixpkgs.nixlore.dev> <95996.patch.e507c77a7d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95996#discussion_r499069180
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crispy-doom/default.nix b/pkgs/games/crispy-doom/default.nix
> @@ -1,33 +1,22 @@
> [...]
> -      url = "https://github.com/chocolate-doom/chocolate-doom/commit/54fb12eeaa7d527defbe65e7e00e37d5feb7c597.diff";
> -      sha256 = "0ww21jn02ld73rkp06f7fqy92jqv8c9q4d1mvsryag1gmvy57znj";
> -    })
> -  ];
> -
>    postPatch = ''
>      sed -e 's#/games#/bin#g' -i src{,/setup}/Makefile.am
> +    grep -lr '^#!/usr/bin/env python$' | xargs -d\\n sed -e 's_^#!.*$_#!${python}/bin/python_' -i

I'm pretty sure `patcheSheBangs` could be used here.
