From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 13:46:23 +0000
Message-ID: <253261.rc1314968235@nixpkgs.nixlore.dev>
In-Reply-To: <253261.rc1314951053@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev> <253261.rc1314951053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#discussion_r1314968235
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -182,6 +182,14 @@ let
>                                nixpkgsFun { inherit crossSystem; })
>                                lib.systems.examples;
>  
> +    # The logical inverse of pkgsCross, so that pkgs.pkgsCross.*.pkgsNative == pkgs,
> +    # (and pkgs.pkgsNative == pkgs).
> +    # This way, you can cross compile most things; but replace that one specific
> +    # package that fails to be cross compiled with the native one.
> +    pkgsNative =

I was thinking something including host too, and while probably the most accurate 3 hosts seems to be too confusing (at least, personally). Maybe `pkgsHostNative`? `hostNativePkgs`?
