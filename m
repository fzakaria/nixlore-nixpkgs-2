From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-embedded: make gcc multi-lib (arm32 + thumb)
Date: Sat, 30 Jan 2021 16:31:22 +0000
Message-ID: <111321.rc567272982@nixpkgs.nixlore.dev>
In-Reply-To: <111321.patch.f053612885d5@nixpkgs.nixlore.dev>
References: <111321@nixpkgs.nixlore.dev> <111321.patch.f053612885d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111321#discussion_r567272982
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -139,8 +139,8 @@ let
>        }"
>      ]
>  
> -    ++ (if (enableMultilib || targetPlatform.isAvr)
> -      then ["--enable-multilib" "--disable-libquadmath"]
> +    ++ (if (enableMultilib || targetPlatform.isAvr || (targetPlatform.gcc.enableMultilib or false))

Can we instead default `enableMultilib` based on this? (I know that would have to be per ghc in some caller leading to this file, but I think it's still better to be consistent.)
