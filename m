From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 14:02:47 +0000
Message-ID: <253261.rc1314987045@nixpkgs.nixlore.dev>
In-Reply-To: <253261.rc1314960099@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev> <253261.rc1314960099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#discussion_r1314987045
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -182,6 +182,14 @@ let
> [...]
>                                lib.systems.examples;
>  
> +    # The logical inverse of pkgsCross, so that pkgs.pkgsCross.*.pkgsNative == pkgs,
> +    # (and pkgs.pkgsNative == pkgs).
> +    # This way, you can cross compile most things; but replace that one specific
> +    # package that fails to be cross compiled with the native one.
> +    pkgsNative =
> +      nixpkgsFun { localSystem = stdenv.hostPlatform; crossSystem = null; }

And if it should be `= self'` and if overlays work properly, there are a few tests in the commit I linked.
