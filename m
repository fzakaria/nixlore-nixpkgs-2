From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: statically link against magma
Date: Thu, 20 Jul 2023 14:43:18 +0000
Message-ID: <238465.rc1269568844@nixpkgs.nixlore.dev>
In-Reply-To: <238465.patch.e5c51a38d937@nixpkgs.nixlore.dev>
References: <238465@nixpkgs.nixlore.dev> <238465.patch.e5c51a38d937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238465#discussion_r1269568844
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12319,6 +12319,10 @@ self: super: with self; {
>  
>    torch = callPackage ../development/python-modules/torch {
>      cudaSupport = pkgs.config.cudaSupport or false;
> +    magma =
> +      if pkgs.config.cudaSupport or false
> +      then pkgs.magma-cuda-static
> +      else pkgs.magma;

Should we move this down to package definition?
With the current approach,

- 👍🏻 `(import <nixpkgs> { config.cudaSupport = true; }).torch` correctly uses static magma
- 👎🏻 `(import <nixpkgs> { }).torch.override { cudaSupport = true; }` uses shared magma

Lowering the defaults to package-level, the second expression would also use static magma
