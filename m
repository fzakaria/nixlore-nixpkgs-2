From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Wed, 14 Oct 2020 17:46:56 +0000
Message-ID: <99984.rc504861228@nixpkgs.nixlore.dev>
In-Reply-To: <99984.rc503929523@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev> <99984.rc503929523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#discussion_r504861228
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/libc++/default.nix b/pkgs/development/compilers/llvm/11/libc++/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation {
>    buildInputs = [ libcxxabi ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
>  
>    cmakeFlags = [
> -    "-DLIBCXX_LIBCPPABI_VERSION=2"
> +    "-DLIBCXX_STANDALONE_BUILD=OFF"

Actually it should be `ON`, and then it is redundant, removed in 487cd18f322cdbcf6ffab0c9e9ea0da1456f45f9.
