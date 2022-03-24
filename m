From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 18:00:59 +0000
Message-ID: <164943.rc834586124@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc833221929@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc833221929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834586124
X-GitHub-Login: flokli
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

Checking why we have to set `IgnoreOnIsolate` here.

I assume if we stop switching to stage2, but directly to the other systemd (via `systemctl switch-root`) things could work.
