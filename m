From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Mon, 12 Oct 2020 13:05:36 +0000
Message-ID: <99984.rc503282529@nixpkgs.nixlore.dev>
In-Reply-To: <99984.patch.cffb7cfbf755@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev> <99984.patch.cffb7cfbf755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#discussion_r503282529
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt.nix b/pkgs/development/compilers/llvm/11/compiler-rt.nix
> @@ -60,6 +62,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace cmake/builtin-config-ix.cmake \
>        --replace 'set(X86 i386)' 'set(X86 i386 i486 i586 i686)'
>    '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace cmake/builtin-config-ix.cmake \
> +      --replace 'set(ARM64 arm64 arm64e)' 'set(ARM64)'

Since `nix` is not supported on Apple Silicon for now: #95903.
