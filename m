From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Sat, 27 May 2023 10:14:39 +0000
Message-ID: <233112.rc1207851416@nixpkgs.nixlore.dev>
In-Reply-To: <233112.patch.40d608b3eb12@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev> <233112.patch.40d608b3eb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112#discussion_r1207851416
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18391,6 +18391,8 @@ with pkgs;
>  
>    global = callPackage ../development/tools/misc/global { };
>  
> +  glualint = haskell.lib.compose.justStaticExecutables haskell.packages.ghc90.glualint;

The static build of glualint is there for distributing glualint to non-NixOS Linux distributions. For NixOS I think it should be fine to use the regular dynamically linked version.

As for the GHC version, glualint currently builds against 9.4. GHC 9.0 should also work, but I think it might be best to use Nixpkgs' default GHC version. At this moment I believe that's 9.2.
