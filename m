From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Wed, 26 Apr 2023 20:14:23 +0000
Message-ID: <228374.rc1178350263@nixpkgs.nixlore.dev>
In-Reply-To: <228374.patch.82cfc4f106e6@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.patch.82cfc4f106e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178350263
X-GitHub-Login: rrbutani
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

```suggestion
    cmakeFlagsArray+=("-DCMAKE_LIPO=$(command -v ${stdenv.cc.targetPrefix}lipo)")
  '' + lib.optionalString (!useLLVM && !haveLibc) ''
    cmakeFlagsArray+=("-DCMAKE_C_FLAGS=-nodefaultlibs")
  '' + lib.optionalString (useLLVM && !haveLibc) ''
    cmakeFlagsArray+=("-DCMAKE_C_FLAGS=-nodefaultlibs -ffreestanding")
  ''
```

Not sure splitting out the last two is actually necessary though; I assume `-nodefaultlibs` was supposed to be gated on `useLLVM` like in the other package sets?
