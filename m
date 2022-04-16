From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Add basic LUKS support
Date: Sat, 16 Apr 2022 23:43:22 +0000
Message-ID: <168554.rc851682579@nixpkgs.nixlore.dev>
In-Reply-To: <168554.rc851660564@nixpkgs.nixlore.dev>
References: <168554@nixpkgs.nixlore.dev> <168554.rc851660564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168554#discussion_r851682579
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

Disabling `fallbackToPassword` definitely *can* cause your system to fail to boot if the option is just ignored. You expect it to fallback to your password but it doesn't and it fails instead.
