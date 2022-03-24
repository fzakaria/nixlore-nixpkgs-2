From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 00:25:51 +0000
Message-ID: <164943.rc833821794@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc833221929@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc833221929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r833821794
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,379 @@
> [...]
> +      # we isolate for switch-root. Use a dummy package so that
> +      # generateUnits will generate drop-ins instead of unit files.
> +      packages = [(pkgs.runCommand "dummy" {} ''
> +        mkdir -p $out/etc/systemd/system
> +        touch $out/etc/systemd/system/systemd-{makefs,growfs}@.service
> +      '')];
> +      services."systemd-makefs@".unitConfig.IgnoreOnIsolate = true;
> +      services."systemd-growfs@".unitConfig.IgnoreOnIsolate = true;

@flokli I'm not sure that other distros actually use `systemd-makefs` or `systemd-growfs` in initrd. [For instance, the fedora guide for installing a fedora image on an sd card for raspberry pi](https://docs.fedoraproject.org/en-US/quick-docs/raspberry-pi/#installing-fedora-on-a-raspberry-pi-for-linux-users_rpi) tells you to resize the root fs manually before booting the sd image on the pi.
