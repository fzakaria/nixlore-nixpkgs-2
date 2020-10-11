From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 11 Oct 2020 17:12:19 +0000
Message-ID: <100066.rc502941520@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502940603@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502940603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502941520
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

Also the use of both `withOCC` variable and `withOCCE` is confusing for someone reading this.
