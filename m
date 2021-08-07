From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sd-card: add armv7l rpi4 support, add extraRpiFirmwareConfig option
Date: Sat, 07 Aug 2021 10:22:05 +0000
Message-ID: <132677.rc684615402@nixpkgs.nixlore.dev>
In-Reply-To: <132677.rc683928341@nixpkgs.nixlore.dev>
References: <132677@nixpkgs.nixlore.dev> <132677.rc683928341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132677#discussion_r684615402
X-GitHub-Login: yorickvP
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

The config.txt is not quite ini, settings can have spaces and headers can be nested.
