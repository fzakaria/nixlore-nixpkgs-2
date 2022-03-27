From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.buildDunePackage: add support for dune 3 (w/ related additions & updates)
Date: Sun, 27 Mar 2022 12:33:21 +0000
Message-ID: <164455.rc835900767@nixpkgs.nixlore.dev>
In-Reply-To: <164455.patch.707235fca55a@nixpkgs.nixlore.dev>
References: <164455@nixpkgs.nixlore.dev> <164455.patch.707235fca55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164455#discussion_r835900767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -1,8 +1,11 @@
> -{ lib, stdenv, ocaml, findlib, dune_1, dune_2 }:
> +{ lib, stdenv, ocaml, findlib, dune_1, dune_2, dune_3 }:
>  
>  { pname, version, nativeBuildInputs ? [], enableParallelBuilding ? true, ... }@args:
>  
> -let Dune = if args.useDune2 or true then dune_2 else dune_1; in
> +let Dune =
> +  let dune-version = args . duneVersion or (if args.useDune2 or true then "2" else "1"); in

```suggestion
  let dune-version = args.duneVersion or (if args.useDune2 or true then "2" else "1"); in
```
or am I missing something here?
