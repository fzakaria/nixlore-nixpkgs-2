From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Tue, 25 Apr 2023 16:20:35 +0000
Message-ID: <226145.rc1176757471@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1176757471
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -224,11 +227,12 @@ in let
> [...]
>          ]
> -        ++ lib.optional (!stdenv.targetPlatform.isWasm) "--unwindlib=libunwind"
> +        ++ lib.optional (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isUefi) "--unwindlib=libunwind"
>          ++ lib.optional
>            (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
>            "-lunwind"
>          ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
> +      dontWrap = stdenv.targetPlatform.isUefi;

ditto; is this needed?
