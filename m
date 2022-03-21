From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 23:20:00 +0000
Message-ID: <165151.rc831618140@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831587354@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831587354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831618140
X-GitHub-Login: vtuan10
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

Yes, see my answer above. This is just a standalone helper script.
