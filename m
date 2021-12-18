From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcHEAD: refine enableDwarf platform condition for darwin
Date: Sat, 18 Dec 2021 22:28:32 +0000
Message-ID: <150177.rc771871980@nixpkgs.nixlore.dev>
In-Reply-To: <150177.rc767717659@nixpkgs.nixlore.dev>
References: <150177@nixpkgs.nixlore.dev> <150177.rc767717659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150177#discussion_r771871980
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -14,6 +14,7 @@
>    # Libdw.c only supports x86_64, i686 and s390x
>  , enableDwarf ? stdenv.targetPlatform.isx86 &&
>                  !stdenv.targetPlatform.isDarwin &&
> +                !stdenv.hostPlatform.isDarwin &&
>                  !stdenv.targetPlatform.isWindows

Thanks, makes sense. Applied :)
