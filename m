From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11: 11.0.0 -> 11.0.1
Date: Sat, 09 Jan 2021 20:06:22 +0000
Message-ID: <105394.rc554467109@nixpkgs.nixlore.dev>
In-Reply-To: <105394.patch.9d1816e29e87@nixpkgs.nixlore.dev>
References: <105394@nixpkgs.nixlore.dev> <105394.patch.9d1816e29e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105394#discussion_r554467109
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
> @@ -8,12 +8,12 @@ let
> [...]
> -    src = fetch "clang" "02ajkij85966vd150iy246mv16dsaph1kfi0y8wnncp8w6nar5hg";
> +    src = fetch "clang" "0kab4zmkxffg98a3rx95756jlwhxflalin5w05g1anpwxv175xbk";
>      inherit clang-tools-extra_src;
>  
>      unpackPhase = ''
>        unpackFile $src
> -      mv clang-${version}* clang
> +      mv clang-* clang

```suggestion
      mv clang-${release_version}* clang
```

Probably doesn't matter but from your commit message:
> it was looking for `clang-11.0.1-rc2.src` but actually it is `clang-11.0.1rc2.src`

this should also work and would be consistent with your other change below.
