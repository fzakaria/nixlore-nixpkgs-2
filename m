From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Thu, 30 Mar 2023 11:24:39 +0000
Message-ID: <223745.rc1153114667@nixpkgs.nixlore.dev>
In-Reply-To: <223745.rc1152555105@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev> <223745.rc1152555105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#discussion_r1153114667
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bitstring/ppx.nix b/pkgs/development/ocaml-modules/bitstring/ppx.nix
> @@ -9,7 +9,9 @@ else
>  
>  buildDunePackage rec {
>    pname = "ppx_bitstring";
> -  inherit (bitstring) version useDune2 src;
> +  inherit (bitstring) version src;
> +
> +  duneVersion = "3";

Because of this:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/ocaml/dune.nix#L42

Feel free to try it and see for yourself.
