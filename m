From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Tue, 28 Mar 2023 21:13:20 +0000
Message-ID: <222524.rc1151157889@nixpkgs.nixlore.dev>
In-Reply-To: <222524.rc1151126610@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.rc1151126610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1151157889
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dune-configurator/default.nix b/pkgs/development/ocaml-modules/dune-configurator/default.nix
> @@ -1,17 +1,22 @@
> [...]
>  
> -  inherit (dune_2) src version patches;
> +  inherit (dune_3) src version patches;
>  
> -  duneVersion = "2";
> +  # This fixes finding csexp
> +  postPatch = ''
> +    rm -rf ./vendor

At nixpkgs, whenever possible, vendored dependencies are avoided, unless necessary.

Good reasons: avoids duplication, single build (saves resources), shares cache and security patches, etc.

Vendoring problems are handled, whenever found.
