From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Tue, 25 Apr 2023 16:15:53 +0000
Message-ID: <226145.rc1176750264@nixpkgs.nixlore.dev>
In-Reply-To: <226145.rc1176476599@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.rc1176476599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1176750264
X-GitHub-Login: rrbutani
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

I _think_ I wasn't sure whether we wanted to check for `libc == null` here or specifically exempt UEFI targets like we do in `all-packages.nix` (which will complain if it sees `libc == null` for a target it doesn't have special handling for):
https://github.com/NixOS/nixpkgs/blob/132b7981ef4ea88d9810ff286c1bee06bb8bf022/pkgs/top-level/all-packages.nix#L20381-L20404

---

But I think you're right and that this is fine.
