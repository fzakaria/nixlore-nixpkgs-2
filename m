From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: make closer to upstream
Date: Wed, 02 Feb 2022 12:26:07 +0000
Message-ID: <157629.rc797553456@nixpkgs.nixlore.dev>
In-Reply-To: <157629.rc797531775@nixpkgs.nixlore.dev>
References: <157629@nixpkgs.nixlore.dev> <157629.rc797531775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157629#discussion_r797553456
X-GitHub-Login: jvanbruegge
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

I see
