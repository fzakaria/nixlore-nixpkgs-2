From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Tue, 28 Mar 2023 21:43:03 +0000
Message-ID: <222524.rc1151179933@nixpkgs.nixlore.dev>
In-Reply-To: <222524.rc1151126610@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.rc1151126610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1151179933
X-GitHub-Login: Alizter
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

With Dune, the particular vendored dependencies should be carefully checked in case they are being pointed at forks. In this case, csexp is itself maintained by the Dune team so it won't be a problem. However in the next version (3.8) I know that this particular dependency got bumped so we should make sure to bump csexp too.
