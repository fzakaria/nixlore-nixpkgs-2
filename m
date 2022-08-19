From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Fri, 19 Aug 2022 20:55:50 +0000
Message-ID: <187252.rc950552510@nixpkgs.nixlore.dev>
In-Reply-To: <187252.rc948977637@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.rc948977637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r950552510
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

Unremoved. The obvious thing doesn't work.
