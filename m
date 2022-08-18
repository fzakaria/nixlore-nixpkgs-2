From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Thu, 18 Aug 2022 10:49:47 +0000
Message-ID: <187252.rc948981474@nixpkgs.nixlore.dev>
In-Reply-To: <187252.rc948977637@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.rc948977637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r948981474
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -189,14 +190,16 @@ let
> [...]
>        ++ optional installsFirmware "INSTALL_FW_PATH=$(out)/lib/firmware"
>        ++ optionals buildDTBs ["dtbs_install" "INSTALL_DTBS_PATH=$(out)/dtbs"];
>  
>        preInstall = ''
>          installFlagsArray+=("-j$NIX_BUILD_CORES")
> +
> +        # the install scripts expect to find installkernel in ~/bin/installkernel
> +        export HOME=${installkernel}

The previous solution only worked by accident. The upstream install scripts look for `~/bin/${INSTALLKERNEL}` and `/sbin/${INSTALLKERNEL}`, which after the mass-replacement turned into `${HOME}${INSTALLKERNEL}` and `${INSTALLKERNEL}` respectively, and the latter happened to work with what we were passing in. We could patch the path directly into the install scripts, but it's declared in different locations in different kernel releases, so this is easier.
