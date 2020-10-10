From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 21:03:09 +0000
Message-ID: <100066.rc502832069@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502832069
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -46,29 +49,22 @@ assert ngspiceSupport -> libngspice != null;
>  
>  with lib;
>  let
> -  versionConfig = versions.${baseName};
> -
>    # oce on aarch64 fails a test
>    withOCE = oceSupport && !stdenv.isAarch64;
>    withOCC = (withOCCT && !withOCE) || (oceSupport && stdenv.isAarch64);

This as well, put the transition to an assertion in a separate PR, please.
