From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Tue, 01 Aug 2023 18:58:22 +0000
Message-ID: <246577.rc1281029132@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1280841021@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1280841021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1281029132
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ cmake ninja python3 ];
> -  buildInputs = lib.optional (!stdenv.isDarwin && !stdenv.hostPlatform.isWasm) libunwind;
> +  propagatedBuildInputs = lib.optional (!stdenv.isDarwin && !stdenv.hostPlatform.isWasm) libunwind;

Thanks for the review. I think you're right; I think that this is handled for most things in clangUseLLVM, and where it's missing is in a piece that feeds into the libcxx build, possibly `clangNoLibcxx`? I intend to look into this soon.
