From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc wrapper: fix a minor problem in cc-wrapper
Date: Mon, 26 Dec 2022 13:45:05 +0000
Message-ID: <169327.rc1057244992@nixpkgs.nixlore.dev>
In-Reply-To: <169327.rc1057002397@nixpkgs.nixlore.dev>
References: <169327@nixpkgs.nixlore.dev> <169327.rc1057002397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169327#discussion_r1057244992
X-GitHub-Login: wrvsrx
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

Thanks for your advice. I'll add a commit later to add some patches for tools using libcxx-cxxflags.
