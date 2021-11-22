From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcHEAD: fix mingw build
Date: Mon, 22 Nov 2021 02:56:27 +0000
Message-ID: <146959.rc753915426@nixpkgs.nixlore.dev>
In-Reply-To: <146959.patch.8c17cc993b8b@nixpkgs.nixlore.dev>
References: <146959@nixpkgs.nixlore.dev> <146959.patch.8c17cc993b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146959#discussion_r753915426
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -116,11 +113,17 @@ let
> [...]
> +    SplitSections = NO
>    '';
>  
>    # Splicer will pull out correct variations
> -  libDeps = platform: lib.optional enableTerminfo ncurses
> -    ++ [libffi]
> +  libDeps = platform:
> +       [libffi ncurses]

Seems to also be needed in windows now? https://hydra.nixos.org/build/158847644/nixlog/1
