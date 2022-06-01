From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlformat: 0.21.0 -> 0.22.4
Date: Wed, 01 Jun 2022 14:44:38 +0000
Message-ID: <175670.rc886895554@nixpkgs.nixlore.dev>
In-Reply-To: <175670.rc886420928@nixpkgs.nixlore.dev>
References: <175670@nixpkgs.nixlore.dev> <175670.rc886420928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175670#discussion_r886895554
X-GitHub-Login: vbgl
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

Removing some versions from `all-packages.nix` seems to be a good idea. There are certainly too many of them.

My personal preference would be to have just one `ocamlformat` attribute that can be easily overridden to select a specific version (e.g., `ocamlformat.override { version = "0.14.1"; }`). Just beware of code rot.
