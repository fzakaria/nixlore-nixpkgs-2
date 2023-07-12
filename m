From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feature/idea ultimate aarch64 linux
Date: Wed, 12 Jul 2023 12:01:32 +0000
Message-ID: <243053.rc1261074792@nixpkgs.nixlore.dev>
In-Reply-To: <243053.patch.43ccd3296dd4@nixpkgs.nixlore.dev>
References: <243053@nixpkgs.nixlore.dev> <243053.patch.43ccd3296dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243053#discussion_r1261074792
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -57,22 +57,22 @@ openjdk17.overrideAttrs (oldAttrs: rec {
>    buildPhase = ''
>      runHook preBuild
>  
> -    mkdir -p jcef_linux_x64/jmods
> -    cp ${jetbrains.jcef}/* jcef_linux_x64/jmods
> +    mkdir -p jcef_linux_${if stdenv.isAarch64 then "aarch64" else "x64"}/jmods

Can we de-duplicate these `if stdenv.isAarch64 then "aarch64" else "x64"`
