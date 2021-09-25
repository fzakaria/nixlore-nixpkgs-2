From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 25 Sep 2021 17:43:12 +0000
Message-ID: <107056.rc716076074@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc715932146@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc715932146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r716076074
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12797,6 +12797,11 @@ with pkgs;
>  
>    gnudatalanguage = callPackage ../development/interpreters/gnudatalanguage {
>      inherit (llvmPackages) openmp;
> +    # Workaround to make udunits build on Darwin
> +    # Remove this after the platform changes are made
> +    udunits = udunits.overrideAttrs (oldAttrs: {
> +      meta.platforms = lib.platforms.all;
> +    });

Knocked it out after the udunits PR had been merged.
