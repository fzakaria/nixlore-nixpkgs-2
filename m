From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Add basic LUKS support
Date: Sun, 17 Apr 2022 17:46:03 +0000
Message-ID: <168554.rc851785130@nixpkgs.nixlore.dev>
In-Reply-To: <168554.rc851660564@nixpkgs.nixlore.dev>
References: <168554@nixpkgs.nixlore.dev> <168554.rc851660564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168554#discussion_r851785130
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

I understand that it doesn’t literally alter the option to evaluate to `true`, it just has that behavior. But I don’t see how to reconcile “You expect it to fallback to your password but it doesn't and it fails instead” with “the behavior of systemd-stage1 is that of fallbackToPassword”. If you expect it to fall back to your password, and it always falls back to your password, then it has done what you expect. Why should it prevent you from configuring it to do what it was going to do anyway?

(If anything it should change the actual default to `true` and complain if you configured it to _`false`_—perhaps because you were expecting guaranteed unattended boot even if some disks fail to unlock. Though that would be of limited help since someone with that expectation was probably relying on the default rather than an explicit configuration.)
