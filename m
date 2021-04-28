From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: always compile with a gcc stdenv
Date: Wed, 28 Apr 2021 11:19:34 +0000
Message-ID: <119786.rc622078121@nixpkgs.nixlore.dev>
In-Reply-To: <119786.rc621797652@nixpkgs.nixlore.dev>
References: <119786@nixpkgs.nixlore.dev> <119786.rc621797652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119786#discussion_r622078121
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

It's still clang 7 for `useLLVM` right? I think we'll have to check up on this topic anyways. Unfortunately there's still *some* issue with `llvmPackages_7.lldClang` with C++ and libunwind (i. e. `ncurses`' C++ library doesn't compile with `useLLVM` atm).

This is probably something unrelated to this though, I'd expect we can compile musl with clang 7 just fine. I'll try to rememeber to check that later.
