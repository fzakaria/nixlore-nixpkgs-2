From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Add basic LUKS support
Date: Sat, 16 Apr 2022 20:19:23 +0000
Message-ID: <168554.rc851667308@nixpkgs.nixlore.dev>
In-Reply-To: <168554.rc851660564@nixpkgs.nixlore.dev>
References: <168554@nixpkgs.nixlore.dev> <168554.rc851660564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168554#discussion_r851667308
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -853,6 +876,31 @@ in
> [...]
> +          message = "boot.initrd.luks.devices.<name>.fallbackToPassword is implied by systemd stage 1.";
> +        }
> +        { assertion = config.boot.initrd.systemd.enable -> all (dev: dev.preLVM) (attrValues luks.devices);
> +          message = "boot.initrd.luks.devices.<name>.preLVM is not used by systemd stage 1.";
> +        }
> +        { assertion = config.boot.initrd.systemd.enable -> options.boot.initrd.luks.reusePassphrases.highestPrio == defaultPrio;
> +          message = "boot.initrd.luks.reusePassphrases has no effect with systemd stage 1.";
> +        }

FWIW, having `preLVM` or `reusePassphrases` set won't break your expectations, as systemd stage 1 does the correct thing either way so it will do what you wanted without regard for those options. Disabling `fallbackToPassword` would have unexpected results if we didn't error the eval though.

I don't particularly care one way or the other about warnings vs assertions for `preLVM` and `reusePassphrases` though
