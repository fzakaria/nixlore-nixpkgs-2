From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sd-card: add armv7l rpi4 support, add extraRpiFirmwareConfig option
Date: Fri, 06 Aug 2021 03:54:29 +0000
Message-ID: <132677.rc683928341@nixpkgs.nixlore.dev>
In-Reply-To: <132677.patch.5dc813f3b1b3@nixpkgs.nixlore.dev>
References: <132677@nixpkgs.nixlore.dev> <132677.patch.5dc813f3b1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132677#discussion_r683928341
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -150,6 +150,15 @@ in
> [...]
> +    extraRpiFirmwareConfig = mkOption {
> +      type = types.lines;
> +      default = "";
> +      description = ''
> +        Extra options that will be appended to the <literal>/boot/firmware/config.txt</literal> file.
> +        For possible values, see: https://www.raspberrypi.org/documentation/configuration/config-txt/
> +      '';
> +    };

Maybe you can use https://github.com/NixOS/nixpkgs/blob/d258316fba32587b63f1efa14df1f25a50fd25e3/pkgs/pkgs-lib/formats.nix#L60

that seems to be the preferred method after https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
