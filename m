From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sd-card: add armv7l rpi4 support, add extraRpiFirmwareConfig option
Date: Wed, 11 Aug 2021 15:09:25 +0000
Message-ID: <132677.rc686924838@nixpkgs.nixlore.dev>
In-Reply-To: <132677.rc683928341@nixpkgs.nixlore.dev>
References: <132677@nixpkgs.nixlore.dev> <132677.rc683928341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132677#discussion_r686924838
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

`listOf lines` that sounds good to me. It provides at least some level of composability.

> I'm a don't-let-perfect-be-the-enemy-of-good type of person.

Especially so invoking the value of practical progress. :+1: 

I had to read up the filtering rules and indeed it seems a bit difficult. Since we are usually mapping settings to individual hosts in `nix`, this whole filtering is probably not necessary and `[all]` is a good catchall.
