From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Sat, 26 Jun 2021 16:23:51 +0000
Message-ID: <126411.rc659189235@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.efb10ab5dc18@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.efb10ab5dc18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r659189235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/libcxxabi/default.nix b/pkgs/development/compilers/llvm/11/libcxxabi/default.nix
> @@ -29,7 +31,7 @@ stdenv.mkDerivation {
>    ];
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = lib.optional (!stdenv.isDarwin && !stdenv.isFreeBSD && !stdenv.hostPlatform.isWasm) libunwind;
> +  buildInputs = lib.optional withLibunwind libunwind;
>  
>    cmakeFlags = lib.optionals (stdenv.hostPlatform.useLLVM or false) [

```suggestion
  cmakeFlags = lib.optionals standalone [
```
