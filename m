From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Mon, 26 Apr 2021 13:51:41 +0000
Message-ID: <120638.rc620316954@nixpkgs.nixlore.dev>
In-Reply-To: <120638.rc619993823@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev> <120638.rc619993823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#discussion_r620316954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrfs/default.nix b/pkgs/development/python-modules/btrfs/default.nix
> @@ -1,22 +1,31 @@
> [...]
> +
>    meta = with lib; {
>      description = "Inspect btrfs filesystems";
>      homepage = "https://github.com/knorrie/python-btrfs";
>      license = licenses.lgpl3Plus;
> -    platforms = platforms.linux;
> -    maintainers = [ maintainers.evils ];
> +    platforms = platforms.linux ++ platforms.darwin;

> if btrfs-space-calculator is useful on darwin, any reason to think it's not useful on all unix systems?

This is literally the only script that works on non-linux systems. Lets just not go down this rabbit hole and follow the upstreams meta.

https://github.com/knorrie/python-btrfs/blob/113a635793fb565d77fd89ed5e7ecfb8ebfaefc5/setup.py#L35
