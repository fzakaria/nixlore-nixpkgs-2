From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune_3: enable for OCaml < 4.08
Date: Wed, 01 Feb 2023 14:50:59 +0000
Message-ID: <213932.rc1093330307@nixpkgs.nixlore.dev>
In-Reply-To: <213932.patch.98f36b2d744c@nixpkgs.nixlore.dev>
References: <213932@nixpkgs.nixlore.dev> <213932.patch.98f36b2d744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213932#discussion_r1093330307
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

This seems correct (like dune_2 upper) but do you know where the version range is mentioned. IIRC dune require latest ocaml - 2 majors version for building. I can't find in the doc mention about any version.
