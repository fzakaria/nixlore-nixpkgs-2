From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_7.libcxxabi: fix build with gcc
Date: Mon, 08 Nov 2021 12:29:10 +0000
Message-ID: <144935.rc744677527@nixpkgs.nixlore.dev>
In-Reply-To: <144935.patch.3f90cde7195d@nixpkgs.nixlore.dev>
References: <144935@nixpkgs.nixlore.dev> <144935.patch.3f90cde7195d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144935#discussion_r744677527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/libcxxabi/default.nix b/pkgs/development/compilers/llvm/7/libcxxabi/default.nix
> @@ -21,6 +22,13 @@ stdenv.mkDerivation {
>      export TRIPLE=x86_64-apple-darwin
>    '' + lib.optionalString stdenv.hostPlatform.isMusl ''
>      patch -p1 -d $(ls -d libcxx-*) -i ${../../libcxx-0001-musl-hacks.patch}
> +  '' + lib.optionalString (!stdenv.cc.isClang) ''
> +    pushd libcxx-*

is it possible to have more than one `libcxx-*` library?
