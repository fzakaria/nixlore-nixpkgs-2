From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 11:51:48 +0000
Message-ID: <217585.rc1121593143@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1121229900@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1121229900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121593143
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16103,7 +16103,10 @@ with pkgs;
>    };
>    swiPrologWithGui = swiProlog.override { withGui = true; };
>  
> -  tbb = callPackage ../development/libraries/tbb { };
> +  tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
> +  tbb_2021_8 = callPackage ../development/libraries/tbb { };
> +  # many packages fail with latest version, so they need to be updated one-by-one
> +  tbb = tbb_2020_3;

> if a single address space loads multiple library versions there will likely be troubles

can we solve that by showing an error when evaluating a package that has dependencies that use the same library in different versions? it would be hard to know which package is a library and which is the same library, but in a different version. nix does not even have a concept of a package

we could have metadata for libraries like using `outputs = [ "lib" "dev" ];` and define lib as default (out) and a policy to use the same package name and only use different version, so nix can compare them

since nix already knows all dependencies, i think it could be solvable at evaluation time
