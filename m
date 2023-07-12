From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feature/idea ultimate aarch64 linux
Date: Wed, 12 Jul 2023 12:03:14 +0000
Message-ID: <243053.rc1261076586@nixpkgs.nixlore.dev>
In-Reply-To: <243053.patch.43ccd3296dd4@nixpkgs.nixlore.dev>
References: <243053@nixpkgs.nixlore.dev> <243053.patch.43ccd3296dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243053#discussion_r1261076586
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -122,13 +139,13 @@ in stdenv.mkDerivation rec {
> [...]
> +    cp ${clang-format} tools/buildtools/linux64/clang-format
>      chmod +w tools/buildtools/linux64/clang-format
>  
>      mkdir jcef_build
>      cd jcef_build
>  
> -    cmake -G "Ninja" -DPROJECT_ARCH="x86_64" -DCMAKE_BUILD_TYPE=${buildType} ..
> +    cmake -G "Ninja" -DPROJECT_ARCH="${if stdenv.isAarch64 then "arm64" else "x86_64"}" -DCMAKE_BUILD_TYPE=${buildType} ..

Also dedup these.
