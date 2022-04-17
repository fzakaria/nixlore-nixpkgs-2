From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Add basic LUKS support
Date: Sun, 17 Apr 2022 21:47:30 +0000
Message-ID: <168554.rc851807557@nixpkgs.nixlore.dev>
In-Reply-To: <168554.rc851660564@nixpkgs.nixlore.dev>
References: <168554@nixpkgs.nixlore.dev> <168554.rc851660564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168554#discussion_r851807557
X-GitHub-Login: andersk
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

> @andersk I'm suggesting that if a user writes `fallbackToPassword = false;` in their nixos configuration, we need that to be an error, not a warning, because it will not behave as expected.

That would be a reasonable check. It is not, however, the check performed by this code. This code throws an error on `fallbackToPassword = true`.
