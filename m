From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 17:51:59 +0000
Message-ID: <164943.rc834578547@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc833220769@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc833220769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834578547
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

done in 74bae067487b1292edf5e97962de2bccb014ca15.
