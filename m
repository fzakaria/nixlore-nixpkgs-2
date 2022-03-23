From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Wed, 23 Mar 2022 12:46:49 +0000
Message-ID: <164943.rc833220769@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r833220769
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,379 @@
> [...]
> +        {
> +          object = builtins.toFile "passwd" "root:x:0:0:System Administrator:/root:/bin/bash";
> +          symlink = "/etc/passwd";
> +        }
> +        {
> +          object = builtins.toFile "shadow" "root:${config.boot.initrd.systemd.emergencyHashedPassword}:::::::";
> +          symlink = "/etc/shadow";
> +        }

We might want to extract `fakeNss` from `pkgs/build-support/docker/default.nix` (which should fix looking up group names, too), and use this for /etc/groups and /etc/passwd - and only set `/etc/shadow` here.
