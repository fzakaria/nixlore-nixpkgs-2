From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune_3: enable for OCaml < 4.08
Date: Wed, 01 Feb 2023 18:04:17 +0000
Message-ID: <213932.rc1093565795@nixpkgs.nixlore.dev>
In-Reply-To: <213932.rc1093330307@nixpkgs.nixlore.dev>
References: <213932@nixpkgs.nixlore.dev> <213932.rc1093330307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213932#discussion_r1093565795
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -357,7 +357,12 @@ let
>        then pkgs.dune_2
>        else throw "dune_2 is not available for OCaml ${ocaml.version}";
>  
> -    dune_3 = callPackage ../development/tools/ocaml/dune/3.nix { };
> +    dune_3 =
> +      if lib.versionAtLeast ocaml.version "4.08"

e.g. https://github.com/ocaml/opam-repository/blob/d9d1fc2cde92926573cad64853c29d02dbd5e2a6/packages/dune/dune.3.6.0/opam#L45
