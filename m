From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.7.3 -> 5.8
Date: Sun, 23 Apr 2023 12:07:30 +0000
Message-ID: <225197.rc1174567947@nixpkgs.nixlore.dev>
In-Reply-To: <225197.patch.c96a05a29339@nixpkgs.nixlore.dev>
References: <225197@nixpkgs.nixlore.dev> <225197.patch.c96a05a29339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225197#discussion_r1174567947
X-GitHub-Login: RaitoBezarius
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

Please apply this change to llvm/git/compiler-rt too if needed, cc @rrbutani
