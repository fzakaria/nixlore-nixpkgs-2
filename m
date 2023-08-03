From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 00:05:02 +0000
Message-ID: <246577.rc1282516861@nixpkgs.nixlore.dev>
In-Reply-To: <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1282516861
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
> @@ -62,7 +60,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake ninja python3 ]
>      ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
>  
> -  buildInputs = lib.optionals (!headersOnly) [ cxxabi ];
> +  buildInputs = (
> +    lib.optional (!headersOnly) cxxabi ++

Unless the optional is only ever going to be one thing, it seems better to leave it as a list. This also matches the the style used elsewhere in the LLVM derivations.

```suggestion
  buildInputs = lib.optionals (!headersOnly) [ cxxabi ]
```
