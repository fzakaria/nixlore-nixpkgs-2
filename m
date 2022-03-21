From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 22:16:37 +0000
Message-ID: <165151.rc831587354@nixpkgs.nixlore.dev>
In-Reply-To: <165151.patch.c49f15e87b09@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.patch.c49f15e87b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831587354
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/klipper-genconf.nix b/pkgs/servers/klipper/klipper-genconf.nix
> @@ -0,0 +1,21 @@
> [...]
> +    python2
> +    pkgsCross.avr.stdenv.cc
> +    gnumake
> +  ];
> +  text = ''
> +    CURRENT_DIR=$(pwd)
> +    TMP=$(mktemp -d)
> +    make -C ${klipper.src} OUT="$TMP" KCONFIG_CONFIG="$CURRENT_DIR/config" menuconfig

This doesn't look right to me, menuconfig is going to run an interactive application during a build.
