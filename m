From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Mon, 12 Oct 2020 17:46:51 +0000
Message-ID: <100066.rc503444917@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502940603@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502940603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r503444917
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

No keep it, besides the typo, everything is perfect IMO - this as well.
