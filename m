From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Sun, 08 Jan 2023 11:27:02 +0000
Message-ID: <209536.rc1064125930@nixpkgs.nixlore.dev>
In-Reply-To: <209536.rc1064118248@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev> <209536.rc1064118248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#discussion_r1064125930
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15036,6 +15044,13 @@ with pkgs;
>      targetLlvm = targetPackages.llvmPackages_14.llvm or llvmPackages_14.llvm;
>    }));
>  
> +  llvmPackages_15 = recurseIntoAttrs (callPackage ../development/compilers/llvm/15 ({
> +    inherit (stdenvAdapters) overrideCC;
> +    buildLlvmTools = buildPackages.llvmPackages_15.tools;
> +    targetLlvmLibraries = targetPackages.llvmPackages_15.libraries or llvmPackages_15.libraries;
> +    stdenv = llvmPackages_13.stdenv;

I think It is not the correct way to require a recent version of clang because it has reference to llvm11 (from darwin stdenv):

```
$ nix-store -qR $(nix-store -qd /nix/store/n58zxqjx4lz785swd6xxcxv03la5lhfv-libcxxabi-15.0.6) | grep llvm
/nix/store/yww9hd80ikq72zrvkdk36picpqgvsh8b-llvm-11.1.0.src.tar.xz.drv
/nix/store/6wv8acdd7bm7npixgr3rk86mf55fj47c-llvm-config-link-static.patch
/nix/store/2mkz2cmqwg45xv7xfsj9idsb39maipmr-llvm-11.1.0.drv
/nix/store/cpnly3bmw6blsryxfgp2hs8ig2jz2aaz-llvm-13.0.1.drv
```

EDIT: after using `nix-store --tree -q` I see no llvm11 as direct dependencies.
