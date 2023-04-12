From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: mark more as broken
Date: Wed, 12 Apr 2023 12:24:31 +0000
Message-ID: <225775.rc1164058517@nixpkgs.nixlore.dev>
In-Reply-To: <225775.rc1163959377@nixpkgs.nixlore.dev>
References: <225775@nixpkgs.nixlore.dev> <225775.rc1163959377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225775#discussion_r1164058517
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -14,9 +14,12 @@ let
> [...]
>    addToPropagatedBuildInputsWithPkgConfig = pkg: old:
>      (addPkgConfig old) // (addToPropagatedBuildInputs pkg old);
> +  broken = old: { meta = old.meta // { broken = true; }; };
>    brokenOnDarwin = old: { meta = old.meta // { broken = stdenv.isDarwin; }; };
>  in {
> -  allegro = addToBuildInputsWithPkgConfig [ pkgs.allegro5 pkgs.libglvnd ];
> +  allegro = old:
> +    (brokenOnDarwin old)

> Next time your mark a package broken can you add a comment indicating the failure so if someone fix an error it can see if this error appear in other place ?

#225889 for the darwin part.
