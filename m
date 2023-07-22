From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 22:13:06 +0000
Message-ID: <244907.rc1271353889@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271353889
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,69 @@
> [...]
> +      description = lib.mdDoc ''
> +        An attribute set of builder for any potential bootloader.
> +        This is set internally by each bootloader with their
> +        final system boot builder script.
> +      '';
> +    };
> +    boot.loader.enabled = mkOption {
> +      type = types.listOf (types.enum [ "systemd-boot" "grub" ]); # TODO: this will break the doc evaluation? (builtins.attrNames cfg.builders));

is the order even important? if it's not we could just enforce that every loader adds an `enable` option.

the docs problem can be avoided by setting the final type description to something like ``list of available loaders (eg `systemd-boot`)``
