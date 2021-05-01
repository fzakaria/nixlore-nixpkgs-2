From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Sat, 01 May 2021 18:32:39 +0000
Message-ID: <111487.rc624547627@nixpkgs.nixlore.dev>
In-Reply-To: <111487.rc624468743@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.rc624468743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r624547627
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -13,21 +13,18 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = lib.optional stdenv.hostPlatform.isDarwin libcxxabi;
>  
>    NIX_CFLAGS_COMPILE = [
>      "-DSCUDO_DEFAULT_OPTIONS=DeleteSizeMismatch=0:DeallocationTypeMismatch=0"
>    ];
>  
>    cmakeFlags = [
> +    "-DCOMPILER_RT_OS_DIR="

@thefloweringash sorry about that. Does this effect the current 7-based bootstrapping or just the new one?
