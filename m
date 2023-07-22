From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 20:47:56 +0000
Message-ID: <244907.rc1271341194@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271341194
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,66 @@
> [...]
> +      '';
> +    };
> +    boot.loader.enabled = mkOption {
> +      type = types.enum [
> +        "systemd-boot"
> +        "grub"
> +        "generic-extlinux-compatible"
> +      ];

I don't know what the evaluation performance implications are, but I have a scheme in use for Mobile NixOS that makes "subnamespaces" self-describing with enums. (Ignore the mess, and ignore the fact it looks suspiciously related at the surface...)

 - https://github.com/NixOS/mobile-nixos/blob/ba4638836e94a8f16d1d1f9e8c0530b86078029c/modules/system-types.nix#L15
 - https://github.com/NixOS/mobile-nixos/blob/ba4638836e94a8f16d1d1f9e8c0530b86078029c/modules/system-types.nix#L34
 - https://github.com/NixOS/mobile-nixos/blob/ba4638836e94a8f16d1d1f9e8c0530b86078029c/modules/system-types.nix#L26-L28

And e.g.

 - https://github.com/NixOS/mobile-nixos/blob/ba4638836e94a8f16d1d1f9e8c0530b86078029c/modules/system-types/depthcharge/default.nix#L55

Such a scheme would be *especially* useful to allow external bootloader interfaces to be added without modifying NixOS proper.

In fact [it ended-up useful for out-of-tree and off-topic shenanigans](https://github.com/samueldr/mobile-nixos-extra-devices/blob/78748578253347f72c1ba7997aeef4badedb767b/devices/anbernic-rg351p/system-type.nix#L114)!
