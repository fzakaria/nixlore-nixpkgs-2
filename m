From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hercules-ci-*, cachix: nix: 2.3 -> 2.4
Date: Wed, 10 Nov 2021 17:15:29 +0000
Message-ID: <145383.rc746810221@nixpkgs.nixlore.dev>
In-Reply-To: <145383.patch.f4c24b78d337@nixpkgs.nixlore.dev>
References: <145383@nixpkgs.nixlore.dev> <145383.patch.f4c24b78d337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145383#discussion_r746810221
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -935,11 +935,11 @@ self: super: builtins.intersectAttrs super {
>  
>    rel8 = addTestToolDepend super.rel8 pkgs.postgresql;
>  
> -  cachix = generateOptparseApplicativeCompletion "cachix" (super.cachix.override { nix = pkgs.nix_2_3; });
> +  cachix = addBuildDepends (generateOptparseApplicativeCompletion "cachix" (super.cachix.override { nix = pkgs.nix_2_4; })) [ pkgs.nlohmann_json ];

Maybe `nix_2_4` should propagate `nhlohmann_json`?
