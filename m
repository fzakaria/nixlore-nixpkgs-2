From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: mark more as broken
Date: Wed, 12 Apr 2023 11:38:51 +0000
Message-ID: <225775.rc1164008279@nixpkgs.nixlore.dev>
In-Reply-To: <225775.rc1163959377@nixpkgs.nixlore.dev>
References: <225775@nixpkgs.nixlore.dev> <225775.rc1163959377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225775#discussion_r1164008279
X-GitHub-Login: Et7f3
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

> Since I dont have access to a darwin machine, your work in fixing those packages is appreciated.

https://github.com/winterqt/darwin-build-box.

Np placing this kind of link can be good also.
