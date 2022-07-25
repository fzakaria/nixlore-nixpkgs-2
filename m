From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 2022-01-07 -> 2022-25-07, add README
Date: Mon, 25 Jul 2022 18:19:16 +0000
Message-ID: <182840.rc929171065@nixpkgs.nixlore.dev>
In-Reply-To: <182840.rc929052625@nixpkgs.nixlore.dev>
References: <182840@nixpkgs.nixlore.dev> <182840.rc929052625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182840#discussion_r929171065
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13873,7 +13873,13 @@ with pkgs;
>      stdenv = gcc7Stdenv;
>    }));
>  
> -  llvmPackages_latest = llvmPackages_13;
> +  llvmPackages_latest = recurseIntoAttrs (callPackage ../development/compilers/llvm/git ({

Agreed. I've moved `llvmPackages_git` from `top-level/aliases.nix` to `top-level/all-packages.nix`. I'm unsure if that is necessary, the comment above `llvmPackages_git` seems to indicate the package set is only for integration testing:
```
  # LLVM packages for (integration) testing that should not be used inside Nixpkgs:
  llvmPackages_git = recurseIntoAttrs (callPackage ../development/compilers/llvm/git {
    inherit (stdenvAdapters) overrideCC;
    buildLlvmTools = buildPackages.llvmPackages_git.tools;
    targetLlvmLibraries = targetPackages.llvmPackages_git.libraries;
  });
```
I can revert if necessary, leaving only the patch changes and top-level unchanged.
