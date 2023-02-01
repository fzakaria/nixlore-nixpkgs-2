From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune_3: enable for OCaml < 4.08
Date: Wed, 01 Feb 2023 18:11:02 +0000
Message-ID: <213932.rc1093571895@nixpkgs.nixlore.dev>
In-Reply-To: <213932.rc1093330307@nixpkgs.nixlore.dev>
References: <213932@nixpkgs.nixlore.dev> <213932.rc1093330307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213932#discussion_r1093571895
X-GitHub-Login: Et7f3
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

Ok for this one thanks. For the bound 4.02 I didn't find it on ocamlfind-secondary-compiler I just found this line in README https://github.com/ocaml/dune#requirements

I had this in mind https://dune.build/blog/dune-2-coming-soon/

> For this reason, starting from version 2.0.0 Dune will require a recent version of OCaml to build itself. Dune 2.0.0 will require 4.08.0, when 4.09.0 is released we will immediately start using its new features and so on. But more importantly, we will immediatly start using multicore when it becomes available, since Dune is a project that is likely to benefit from it.
