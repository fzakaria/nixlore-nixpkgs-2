From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] kernel/manual-config: prevent chmod errors when there is no arch specific Makefile
Date: Thu, 31 Dec 2020 10:07:52 +0000
Message-ID: <107525.rc550447484@nixpkgs.nixlore.dev>
In-Reply-To: <107525.rc550437264@nixpkgs.nixlore.dev>
References: <107525@nixpkgs.nixlore.dev> <107525.rc550437264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107525#discussion_r550447484
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -249,8 +249,7 @@ let
>          find .  -type f -name '*.lds' -print0 | xargs -0 -r chmod u-w
>  
>          # Keep root and arch-specific Makefiles
> -        chmod u-w Makefile
> -        chmod u-w arch/$arch/Makefile*
> +        chmod u-w Makefile arch/"$arch"/Makefile*

Its quoted in all other places in this file. Even if I somewhat doubt people will start adding architectures with spaces in them, its good to be consistent I guess?
