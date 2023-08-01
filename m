From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Tue, 01 Aug 2023 17:58:15 +0000
Message-ID: <246577.rc1280972761@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1280841021@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1280841021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1280972761
X-GitHub-Login: Artturin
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

Maybe worth looking in to 
https://github.com/NixOS/nixpkgs/blob/82b98eb23fbdc46226bd3cc0b9632a31361d2090/pkgs/development/compilers/llvm/16/default.nix#L157-L161
https://github.com/NixOS/nixpkgs/blob/82b98eb23fbdc46226bd3cc0b9632a31361d2090/pkgs/development/compilers/llvm/16/default.nix#L242-L263

Im not familiar with the LLVM ecosystem
