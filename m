From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Thu, 08 Dec 2022 14:38:35 +0000
Message-ID: <204125.rc1043427905@nixpkgs.nixlore.dev>
In-Reply-To: <204125.patch.804a0f037d4e@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev> <204125.patch.804a0f037d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#discussion_r1043427905
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20241,7 +20241,9 @@ with pkgs;
>  
>    libcint = callPackage ../development/libraries/libcint { };
>  
> -  libclc = callPackage ../development/libraries/libclc { };
> +  libclc = callPackage ../development/libraries/libclc {
> +    llvmPackages = llvmPackages_latest;

Does it make sense to?:

```suggestion
    llvmPackages = llvmPackages_latest;
    spirv-llvm-translator = spirv-llvm-translator_14;
```
