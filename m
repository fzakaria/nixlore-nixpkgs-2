From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Wed, 29 Mar 2023 05:16:33 +0000
Message-ID: <222524.rc1151404064@nixpkgs.nixlore.dev>
In-Reply-To: <222524.rc1151126610@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.rc1151126610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1151404064
X-GitHub-Login: anmonteiro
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

In any case this is not about what I said or not, it's the [actual dune build command](https://github.com/ocaml/opam-repository/blob/master/packages/dune-build-info/dune-build-info.3.7.0/opam#L23-L38)
