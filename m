From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.7.3 -> 5.8
Date: Sun, 23 Apr 2023 12:15:45 +0000
Message-ID: <225197.rc1174570179@nixpkgs.nixlore.dev>
In-Reply-To: <225197.rc1174567947@nixpkgs.nixlore.dev>
References: <225197@nixpkgs.nixlore.dev> <225197.rc1174567947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225197#discussion_r1174570179
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
> @@ -97,8 +97,6 @@ stdenv.mkDerivation {
>      substituteInPlace cmake/builtin-config-ix.cmake \
>        --replace 'set(X86 i386)' 'set(X86 i386 i486 i586 i686)'
>    '' + lib.optionalString stdenv.isDarwin ''
> -    substituteInPlace cmake/builtin-config-ix.cmake \
> -      --replace 'set(ARM64 arm64 arm64e)' 'set(ARM64)'

Looks like that's already correct on master, since #186575, so no action needed: https://github.com/NixOS/nixpkgs/blob/5649872ad1ebc27c8f653e53c4d20260008dbd68/pkgs/development/compilers/llvm/git/compiler-rt/default.nix#L98-L101

It was probably just a small confusion in all the merges around LLVM 15, which happened after #186575.
