From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 02:25:44 +0000
Message-ID: <210685.rc1070761394@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070256311@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070256311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070761394
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/julia-packages.nix b/pkgs/top-level/julia-packages.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # ALL required Julia packages needed for the ones specified to run.
> +    computeRequiredJuliaPackages = with lib; packages:
> +      let
> +        hasJuliaPackage = drv: drv ? isJuliaPackage;
> +        dependencies = packages':
> +          unique (flatten (catAttrs "requiredJuliaPackages" packages')
> +                  ++ (foldr (p: a: a ++ (dependencies p.requiredJuliaPackages)) [] (filter hasJuliaPackage  packages')));
> +      in unique packages ++ (dependencies packages);

Just noticed that python is actually doing the same thing: requiredPythonModules, just their implementation appears to be more polished: https://github.com/NixOS/nixpkgs/blob/6fecd5a257327db6116b28acdfb45561e65e3dfa/pkgs/development/interpreters/python/python-packages-base.nix#L50
