From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Fri, 24 Sep 2021 22:20:34 +0000
Message-ID: <107056.rc715932146@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r715932146
X-GitHub-Login: AndersonTorres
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

This makes no sense. 

If `udunits.meta.platforms` exclude Darwin, there are two possibilities:

- it does not run in Darwin, therefore forcing it to run in Darwin will fail; therefore, GDL does not run in Darwin.
- it does run in Darwin, therefore the original udunits expression should be modified.
