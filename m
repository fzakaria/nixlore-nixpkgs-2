From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: fix cross build for 32 bit architectures
Date: Fri, 27 Jan 2023 10:12:14 +0000
Message-ID: <212760.rc1088788951@nixpkgs.nixlore.dev>
In-Reply-To: <212760.rc1088768489@nixpkgs.nixlore.dev>
References: <212760@nixpkgs.nixlore.dev> <212760.rc1088768489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212760#discussion_r1088788951
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -52,6 +52,11 @@ let
>      ++ optional enableVMAssertions "-DLUAJIT_USE_ASSERT"
>      ++ optional deterministicStringIds "-DLUAJIT_SECURITY_STRID=0"
>    ;
> +
> +  buildStdenv = if buildPackages.stdenv.isx86_64 && stdenv.is32bit
> +    then buildPackages.pkgsi686Linux.buildPackages.stdenv
> +    else buildPackages.stdenv;

Honestly, I consider the luajit approach of requiring the bitness of the build host to match the build system pretty stupid. It is also the only package I know about that requires it (..although I have not looked for it. It is just from my practice with maintaining packages for OpenWrt.).

I am also afraid that this can't be easily achieved on other platforms. Only some CPUs have the ability to run 32-bit code alongside 64-bit. It is standard on x86\_64 but not necessary on ARM or RISC-V (I think that one of the examples is Apple's chips).

I should have added a comment there that it is a speciality of luajit, not some common approach.
