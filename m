From: "tbidne" <tbidne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: fix tests
Date: Wed, 28 Jun 2023 04:00:23 +0000
Message-ID: <240235.rc1244636114@nixpkgs.nixlore.dev>
In-Reply-To: <240235.rc1244631804@nixpkgs.nixlore.dev>
References: <240235@nixpkgs.nixlore.dev> <240235.rc1244631804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235#discussion_r1244636114
X-GitHub-Login: tbidne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -720,6 +720,17 @@ self: super: builtins.intersectAttrs super {
>      '';
>    }) super.sbv;
>  
> +  rest-rewrite = overrideCabal (drv: {
> +    testToolDepends = (drv.testToolDepends or [ ]) ++ [ pkgs.graphviz pkgs.z3 ];

Ah, I wondered where that information came from. Thanks, will do.
