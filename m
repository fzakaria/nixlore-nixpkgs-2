From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sd-card: add armv7l rpi4 support, add extraRpiFirmwareConfig option
Date: Sun, 08 Aug 2021 10:02:32 +0000
Message-ID: <132677.rc684748722@nixpkgs.nixlore.dev>
In-Reply-To: <132677.rc683928341@nixpkgs.nixlore.dev>
References: <132677@nixpkgs.nixlore.dev> <132677.rc683928341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132677#discussion_r684748722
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

The main difference from .ini is that the config file doesn't have sections, but [filters](https://www.raspberrypi.org/documentation/configuration/config-txt/conditional.md). I'm not sure entirely how to encode this in a structured way, since some filters combine and others change the semantics (the hdmi filters). Would a `listOf lines` that are merged with the resetting `[all]` filter interposed be acceptable to you?

I'd discourage removing this option since I need it personally, and I'm a don't-let-perfect-be-the-enemy-of-good type of person.
