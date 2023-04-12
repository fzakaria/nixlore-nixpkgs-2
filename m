From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: various fixes
Date: Wed, 12 Apr 2023 09:28:57 +0000
Message-ID: <225860.rc1163869692@nixpkgs.nixlore.dev>
In-Reply-To: <225860.patch.2120f22bafa0@nixpkgs.nixlore.dev>
References: <225860@nixpkgs.nixlore.dev> <225860.patch.2120f22bafa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225860#discussion_r1163869692
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -54,8 +58,12 @@ in {
>    sdl2-ttf = addToBuildInputs pkgs.SDL2_ttf;
>    soil = addToPropagatedBuildInputsWithPkgConfig pkgs.libepoxy;
>    sqlite3 = addToBuildInputs pkgs.sqlite;
> -  stemmer = old: (brokenOnDarwin old) // (addToBuildInputs pkgs.libstemmer old);
> -  stfl = addToBuildInputs [ pkgs.ncurses pkgs.stfl ];
> +  stemmer = old:
> +    (addToBuildInputs pkgs.libstemmer old)
> +    // (addToCscOptions [ "-L -lstemmer" ] old);

Maybe there are linking flags propagated from `pkgs.libstemmer` that we are just not handing off to the chicken build. It would be unfortunate if we have to maintain all these linking flags for each package when I think that they are already there somewhere. Then we could get rid of `CSC_OPTIONS` altogether.
