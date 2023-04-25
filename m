From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Tue, 25 Apr 2023 12:56:10 +0000
Message-ID: <226145.rc1176476599@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1176476599
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -208,14 +208,17 @@ in let
>        bintools = tools.bintools-unwrapped;
>      };
>  
> -    clangUseLLVM = wrapCCWith rec {
> +    clangUseLLVM =
> +    if stdenv.targetPlatform.libc == null then
> +      builtins.trace "yo" tools.clangNoLibc # TODO: gate correctly...

@rrbutani what did you mean here for the gating? It seems like it's correct to me?
