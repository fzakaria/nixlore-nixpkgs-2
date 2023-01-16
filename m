From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 10:16:49 +0000
Message-ID: <210685.rc1071061941@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070256033@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070256033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1071061941
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14743,15 +14743,20 @@ with pkgs;
> [...]
>  
> -  julia_16-bin = callPackage ../development/compilers/julia/1.6-bin.nix { };
> -  julia_18-bin = callPackage ../development/compilers/julia/1.8-bin.nix { };
> +  julia_16-bin =  let julia_16-bin' = callPackage ../development/compilers/julia/1.6-bin.nix { };
> +                  in callPackage ../development/compilers/julia/with-packages.nix { julia = julia_16-bin'; };
> +
> +  julia_18-bin = let julia_18-bin' = callPackage ../development/compilers/julia/1.8-bin.nix { };
> +                 in callPackage ../development/compilers/julia/with-packages.nix { julia = julia_18-bin'; };

```
  wrapJulia = callPackage ../development/compilers/julia/wrapper.nix { };
  julia_18-bin-unwrapped = callPackage ../development/compilers/julia/1.8-bin.nix { };
  julia_18-bin = wrapJulia julia_18-bin-unwrapped;
```
maybe
