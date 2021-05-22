From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release-haskell.nix: test static linking as well
Date: Sat, 22 May 2021 16:09:45 +0000
Message-ID: <124025.rc637421242@nixpkgs.nixlore.dev>
In-Reply-To: <124025.rc637402215@nixpkgs.nixlore.dev>
References: <124025@nixpkgs.nixlore.dev> <124025.rc637402215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124025#discussion_r637421242
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -93,6 +96,16 @@ let
>          writers = testPlatforms.writers;
>        };
>  
> +      # test some statically linked packages to catch regressions
> +      # and get some cache going for static compilation with GHC
> +      pkgsStatic.haskellPackages = {
> +        inherit (staticHaskellPackagesPlatforms)

I think this list looks good for now.

In https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-846400891, @rnhmjoj mentioned an issue about packages using TemplateHaskell.  I wonder if `lens` uses TemplateHaskell anywhere.

Well, I'll go ahead and merge this in, and we can see what happens.
