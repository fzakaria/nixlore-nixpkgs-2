From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Fri, 14 Jan 2022 15:40:42 +0000
Message-ID: <153932.rc784945003@nixpkgs.nixlore.dev>
In-Reply-To: <153932.rc784907975@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev> <153932.rc784907975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#discussion_r784945003
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/builder-wow.sh b/pkgs/misc/emulators/wine/builder-wow.sh
> @@ -11,14 +12,14 @@ mkdir -p $TMP/wine-wow $TMP/wine64
>  
>  cd $TMP/wine64
>  sourceRoot=`pwd`
> -configureFlags="--enable-win64"
> +configureFlags="${preFlags} --enable-win64"

Originally I did use `+=`; this, however, caused the `configureFlags` for the 32-bit build to keep the `--enable-win64` flag, which is not intended, so I decided to separate it into `preFlags`, which contains `--with-wayland`, etc. and simply add the flags necessary for `wow` to that.
