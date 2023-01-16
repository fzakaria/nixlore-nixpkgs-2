From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 10:25:00 +0000
Message-ID: <210685.rc1071070764@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070256311@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070256311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1071070764
X-GitHub-Login: fedeinthemix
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

The functions are not the same. My version includes all dependencies recursively, while the Python one only goes down one level.
