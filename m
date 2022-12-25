From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc wrapper: fix a minor problem in cc-wrapper
Date: Sun, 25 Dec 2022 22:02:52 +0000
Message-ID: <169327.rc1057002397@nixpkgs.nixlore.dev>
In-Reply-To: <169327.patch.b59d61aa489b@nixpkgs.nixlore.dev>
References: <169327@nixpkgs.nixlore.dev> <169327.patch.b59d61aa489b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169327#discussion_r1057002397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -359,14 +359,14 @@ stdenv.mkDerivation {
>      ''
>      + optionalString (libcxx == null && (useGccForLibs && gccForLibs.langCC or false)) ''
>        for dir in ${gccForLibs}${lib.optionalString (hostPlatform != targetPlatform) "/${targetPlatform.config}"}/include/c++/*; do
> -        echo "-isystem $dir" >> $out/nix-support/libcxx-cxxflags
> +        echo "-cxx-isystem $dir" >> $out/nix-support/libc-cflags
>        done
>        for dir in ${gccForLibs}${lib.optionalString (hostPlatform != targetPlatform) "/${targetPlatform.config}"}/include/c++/*/${targetPlatform.config}; do
> -        echo "-isystem $dir" >> $out/nix-support/libcxx-cxxflags

Note that these flags are not just consumed by clang but also by some other tools i.e. bindgen for rust.
I think most of these third-party tools are llvm-based but we should at least check if they also support this prefix:

- bindgen
- ccls
- clang-tools/clangd (very likely)
