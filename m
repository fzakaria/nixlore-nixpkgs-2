From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tennix: 1.1 -> 1.3.1
Date: Wed, 07 Dec 2022 08:55:27 +0000
Message-ID: <204859.rc1041927003@nixpkgs.nixlore.dev>
In-Reply-To: <204859.rc1041501857@nixpkgs.nixlore.dev>
References: <204859@nixpkgs.nixlore.dev> <204859.rc1041501857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204859#discussion_r1041927003
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tennix/default.nix b/pkgs/games/tennix/default.nix
> @@ -1,20 +1,21 @@
> [...]
> +  buildInputs = [ python3 SDL SDL_mixer SDL_image SDL_ttf SDL_net ];
>  
> -  preConfigure = ''
> -    makeFlags="PREFIX=$out"
> -    installFlags="PREFIX=$out install"
> +  configurePhase = ''
> +    ./configure --prefix $out
>    '';

The configure script cannot parse `--prefix=/nix/store/…`. As far as I know I can only append with configureFlags and `--prefix=/nix/store…` is always included.
