From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix build on x86_64-darwin
Date: Sat, 08 Jul 2023 06:24:19 +0000
Message-ID: <242108.rc1257081974@nixpkgs.nixlore.dev>
In-Reply-To: <242108.rc1257031976@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev> <242108.rc1257031976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108#discussion_r1257081974
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -244,6 +244,9 @@ let
>      ++ lib.optionals (langD) [
>        "--with-target-system-zlib=yes"
>      ]
> +    ++ lib.optionals (targetPlatform.system == "x86_64-darwin") [

I’ve opened #242202 with some cctools-llvm fixes including one for this issue. I targeted staging-next due to the GCC build failure, but I can retarget staging instead if it would be preferred to use this in the interim.

The fix in that PR is intended to be more general since the problem only affects LLVM 11. Once #241692 is merged, Darwin will use LLVM 16 and not have this issue with the integrated assembler.
