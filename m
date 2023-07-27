From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: fix cross failing to build checks
Date: Thu, 27 Jul 2023 19:10:20 +0000
Message-ID: <245761.rc1276718959@nixpkgs.nixlore.dev>
In-Reply-To: <245761.rc1276692490@nixpkgs.nixlore.dev>
References: <245761@nixpkgs.nixlore.dev> <245761.rc1276692490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245761#discussion_r1276718959
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -46,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
>      umockdev
>    ];
>  
> +  mesonFlags = [
> +    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)

Oh, it's because until it goes through `mkDerivation`, the `doCheck` attr still hasn't been transformed. It looks like `finalAttrs` is resolved after all overrides, but `finalPackage` is after the `mkDerivationSimple` transformations
