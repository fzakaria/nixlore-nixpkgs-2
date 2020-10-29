From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: z80: add cross-compile support
Date: Thu, 29 Oct 2020 15:06:40 +0000
Message-ID: <101993.rc514332590@nixpkgs.nixlore.dev>
In-Reply-To: <101993.patch.6f98129d9d94@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev> <101993.patch.6f98129d9d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993#discussion_r514332590
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8694,11 +8694,12 @@ in
> [...]
> -  gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
> -    then gcc6 else gcc9;
> +  gccFun = callPackage (if stdenv.targetPlatform.isZ80
> +                        then ../development/compilers/z88dk
> +                        else (if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
> +                              then ../development/compilers/gcc/6
> +                              else ../development/compilers/gcc/9));
> +  gcc = if stdenv.targetPlatform.isZ80 then z88dk else if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then gcc6 else gcc9;

Since `z88dk` is not a GCC fork, instead of changing this stuff can you change the compiler selected in the stdenv? See https://github.com/NixOS/nixpkgs/blob/412c9c883bbba8553f6c5e33cd8e7a985d05bba3/pkgs/stdenv/cross/default.nix#L56-L70
