From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.treewide: use dune 3 as default
Date: Mon, 24 Apr 2023 05:37:50 +0000
Message-ID: <223751.rc1174798155@nixpkgs.nixlore.dev>
In-Reply-To: <223751.patch.eeeb2e29997a@nixpkgs.nixlore.dev>
References: <223751@nixpkgs.nixlore.dev> <223751.patch.eeeb2e29997a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223751#discussion_r1174798155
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

why are you removing the entire vendor dir, then some more?
