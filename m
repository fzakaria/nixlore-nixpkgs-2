From: "sledgehammervampire" <sledgehammervampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: make closer to upstream
Date: Wed, 02 Feb 2022 12:10:58 +0000
Message-ID: <157629.rc797542365@nixpkgs.nixlore.dev>
In-Reply-To: <157629.rc797531775@nixpkgs.nixlore.dev>
References: <157629@nixpkgs.nixlore.dev> <157629.rc797531775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157629#discussion_r797542365
X-GitHub-Login: sledgehammervampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32416,8 +32416,16 @@ with pkgs;
> [...]
>  
>    isabelle = callPackage ../applications/science/logic/isabelle {
> -    polyml = lib.overrideDerivation polyml (_: {
> +    polyml = polyml.overrideAttrs (_: {
>        configureFlags = [ "--enable-intinf-as-int" "--with-gmp" "--disable-shared" ];
> +      buildFlags = [ "compiler" ];
> +      version = "for-isabelle-2021-1";
> +      src = fetchFromGitHub {

I want to use a version that matches the upstream distribution as closely as possible just in case Isabelle relies on it. I know that Isabelle relies on a particular version of Z3, and using the version from nixpkgs has broken things before (#99399).
