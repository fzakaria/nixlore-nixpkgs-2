From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 01:54:30 +0000
Message-ID: <170528.rc859307652@nixpkgs.nixlore.dev>
In-Reply-To: <170528.patch.059427718385@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.patch.059427718385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859307652
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -66,11 +67,14 @@ let
> [...]
>        swig
> +      which # for scripts/dtc-version.sh
>      ];
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
>      hardeningDisable = [ "all" ];
>  
> +    enableParallelBuilding = true;

This will need to be verified by building **all** U-Boot derivations, but I believe it should now be working.
