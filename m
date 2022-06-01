From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlformat: 0.21.0 -> 0.22.4
Date: Wed, 01 Jun 2022 14:53:16 +0000
Message-ID: <175670.rc886906139@nixpkgs.nixlore.dev>
In-Reply-To: <175670.rc886420928@nixpkgs.nixlore.dev>
References: <175670@nixpkgs.nixlore.dev> <175670.rc886420928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175670#discussion_r886906139
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
> @@ -72,5 +72,9 @@ rec {
> [...]
>    };
>  
> -  ocamlformat = ocamlformat_0_21_0;
> +  ocamlformat_0_22_4 = mkOCamlformat {
> +    version = "0.22.4";
> +  };
> +
> +  ocamlformat = ocamlformat_0_22_4;

> Is removing older versions of ocamlformat a good idea?

The _script_ over the comment says that the minimum version in use is `0.19.0` so I'm keeping this. However I feel that we shouldn't have so many versions declared on our repository because this can become quite a difficult task to maintain... minor updates on old versions might change the package's/dependency's derivations, aliases that stick forever...
