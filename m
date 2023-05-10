From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Wed, 10 May 2023 16:28:24 +0000
Message-ID: <229786.rc1190151577@nixpkgs.nixlore.dev>
In-Reply-To: <229786@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#discussion_r1190151577
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -385,8 +385,8 @@ rec {
>  
>    apple-m1 = {
>      gcc = {
> -      arch = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc";
> -      cpu = "apple-a13";
> +      arch = "armv8.5a+crc+crypto+dotprod+fp16fml+ras+lse+rdm+rcpc+sm4+sha3+sha2+aes";
> +      cpu = "apple-m1";

Just curious: does this change by any chance affect the hack I recently had to add:

https://github.com/NixOS/nixpkgs/blob/9846599a67e75adf907389a487b111cdd6a5436d/pkgs/development/compilers/gcc/common/platform-flags.nix#L11-L12

Probably not, but one can hope.
