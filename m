From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: always compile with a gcc stdenv
Date: Sat, 01 May 2021 20:56:38 +0000
Message-ID: <119786.rc624564649@nixpkgs.nixlore.dev>
In-Reply-To: <119786.rc621797652@nixpkgs.nixlore.dev>
References: <119786@nixpkgs.nixlore.dev> <119786.rc621797652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119786#discussion_r624564649
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10257,10 +10257,12 @@ in
> [...]
> -    (if stdenv.hostPlatform.useLLVM or false
> -     then buildPackages.llvmPackages_8.lldClangNoLibc
> -     else buildPackages.gccCrossStageStatic);
> +  gccCrossLibcStdenv = overrideCC stdenv buildPackages.gccCrossStageStatic;
> +
> +  crossLibcStdenv =
> +    if stdenv.hostPlatform.useLLVM or false
> +    then overrideCC stdenv buildPackages.llvmPackages_8.lldClangNoLibc

At least `stdenv` itself still uses clang 7.
