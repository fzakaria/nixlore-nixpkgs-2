From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Wed, 26 Apr 2023 22:05:51 +0000
Message-ID: <228374.rc1178442698@nixpkgs.nixlore.dev>
In-Reply-To: <228374.rc1178350263@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.rc1178350263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178442698
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -74,7 +72,10 @@ stdenv.mkDerivation {
>    ];
>  
>    preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    cmakeFlagsArray+=("-DCMAKE_LIPO=$(command -v ${stdenv.cc.targetPrefix}lipo)")
> +    cmakeFlagsArray+=(
> +      "-DCMAKE_LIPO=$(command -v ${stdenv.cc.targetPrefix}lipo)"
> +      "-DCMAKE_C_FLAGS=-nodefaultlibs -ffreestanding"
> +    )

> I assume `-nodefaultlibs` was supposed to be gated on `useLLVM` like in the other package sets?

Probably? I'm going to leave figuring that out to whoever ends up working on LLVM unification — I've had quite enough of it for the time being.  For now, I've just added `-ffreestanding` to the existing condition checked for by LLVM 11.
