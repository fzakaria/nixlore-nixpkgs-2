From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: fix cross build for 32 bit architectures
Date: Fri, 27 Jan 2023 09:51:07 +0000
Message-ID: <212760.rc1088768489@nixpkgs.nixlore.dev>
In-Reply-To: <212760.patch.af2839518ef4@nixpkgs.nixlore.dev>
References: <212760@nixpkgs.nixlore.dev> <212760.patch.af2839518ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212760#discussion_r1088768489
X-GitHub-Login: wegank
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

While this looks good, I wonder if there is a more universal solution that works on other crosses.
