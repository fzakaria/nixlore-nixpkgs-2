From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: various fixes
Date: Wed, 12 Apr 2023 12:12:25 +0000
Message-ID: <225860.rc1164045452@nixpkgs.nixlore.dev>
In-Reply-To: <225860.rc1163869692@nixpkgs.nixlore.dev>
References: <225860@nixpkgs.nixlore.dev> <225860.rc1163869692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225860#discussion_r1164045452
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

If we decide to go with this for the short term the string should start with a space like so: `" -L -lstemmer"`.
