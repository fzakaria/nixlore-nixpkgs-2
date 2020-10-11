From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 11 Oct 2020 17:03:53 +0000
Message-ID: <100066.rc502940603@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502940603
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -41,18 +41,16 @@
> [...]
>  
> -  # oce on aarch64 fails a test
> -  withOCE = oceSupport && !stdenv.isAarch64;
> -  withOCC = (withOCCT && !withOCE) || (oceSupport && stdenv.isAarch64);
> -
>    libraries = callPackages ./libraries.nix versionConfig.libVersion;
>  
> +  withOCC = assert (withOCCT && !withOCE) || (withOCE && stdenv.isAarch64); true;

The idea was to remove this messy assignment. What is the problem with cross enabling all of these features? I understand the lack of aarch64 support, but not this one. Maybe the expression should be simpler in favor of a failing build?
