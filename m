From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Tue, 13 Oct 2020 12:59:30 +0000
Message-ID: <99984.rc503929523@nixpkgs.nixlore.dev>
In-Reply-To: <99984.patch.cffb7cfbf755@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev> <99984.patch.cffb7cfbf755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#discussion_r503929523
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

This doesn't work on Darwin (and elsewhere), because the build directory has the wrong name.
It is `libcxx-11.0.0.src`, but should be `libcxx` according to
```
CMakeLists.txt(31):  if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR OR LIBCXX_STANDALONE_BUILD )
```
