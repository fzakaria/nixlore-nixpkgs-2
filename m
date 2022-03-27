From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Sun, 27 Mar 2022 11:14:46 +0000
Message-ID: <164943.rc835890935@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc833221929@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc833221929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r835890935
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

OK. I feel like this smells like something upstream could handle more gracefully, and we might want to have a talk with them about it at some time, but nothing that should block this ;-)
