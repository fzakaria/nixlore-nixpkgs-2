From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Wed, 07 Jun 2023 12:51:04 +0000
Message-ID: <233112.rc1221538476@nixpkgs.nixlore.dev>
In-Reply-To: <233112.rc1207851416@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev> <233112.rc1207851416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112#discussion_r1221538476
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18391,6 +18391,8 @@ with pkgs;
>  
>    global = callPackage ../development/tools/misc/global { };
>  
> +  glualint = haskell.lib.compose.justStaticExecutables haskell.packages.ghc90.glualint;

Haskell executables are always statically linked, regardless of `justStaticExecutables` or not — that function only gets rid of extra libraries that are installed (profiling, static, dynamic, you name it).
