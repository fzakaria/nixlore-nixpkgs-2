From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.7.3 -> 5.8
Date: Sun, 23 Apr 2023 16:25:13 +0000
Message-ID: <225197.rc1174608511@nixpkgs.nixlore.dev>
In-Reply-To: <225197.rc1174567947@nixpkgs.nixlore.dev>
References: <225197@nixpkgs.nixlore.dev> <225197.rc1174567947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225197#discussion_r1174608511
X-GitHub-Login: rrbutani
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

Apologies, this was another mistake I made; should have been included in https://github.com/NixOS/nixpkgs/pull/194634/commits/09b8886d5e7e2511a8e68cfe04f11cabb07da539.
