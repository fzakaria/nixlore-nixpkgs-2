From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 8 -> 11
Date: Fri, 22 Apr 2022 18:44:00 +0000
Message-ID: <157413.rc856486967@nixpkgs.nixlore.dev>
In-Reply-To: <157413.patch.9b2ca297b637@nixpkgs.nixlore.dev>
References: <157413@nixpkgs.nixlore.dev> <157413.patch.9b2ca297b637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157413#discussion_r856486967
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene-hardened-malloc/default.nix b/pkgs/development/libraries/graphene-hardened-malloc/default.nix
> @@ -41,21 +48,21 @@ lib.fix (self: stdenv.mkDerivation rec {
> [...]
>          mkdir -p $out/test
> -        cp -r test/simple-memory-corruption $out/test/simple-memory-corruption
> +        cp -r test $out/test
>  
>          mkdir -p $out/bin
>          makeWrapper ${python3.interpreter} $out/bin/run-tests \
> -          --add-flags "-I -m unittest discover --start-directory $out/test/simple-memory-corruption"
> +          --add-flags "-I -m unittest discover --start-directory $out/test

Spotted the problem. Missing close quote.
