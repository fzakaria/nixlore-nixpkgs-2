From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Tue, 03 May 2022 20:15:24 +0000
Message-ID: <168269.rc864184727@nixpkgs.nixlore.dev>
In-Reply-To: <168269.patch.f989e13983fd@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev> <168269.patch.f989e13983fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#discussion_r864184727
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -78,6 +85,95 @@ let
> [...]
> +        awkCmd = "${pkgs.gawk}/bin/awk";
> +        inherit cfgZfs;
> +      }) + ''
> +        poolImported "${pool}" && exit
> +        echo -n "importing ZFS pool \"${pool}\"..."
> +        # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
> +        for trial in `seq 1 60`; do
> +          poolReady "${pool}" && poolImport "${pool}" && break

Since I'm telling stories, note that this only works (on the C2750) because `zpool import` takes a while. It definitely doesn't "wait for a minute at most" here. That's probably fine though.

I always intended to get back and rewrite this in a saner language. Never happened, but I could easily be bribed into doing so now if you think it's a good idea; one virtual cookie will do.

The shell code certainly takes less space than even the most minimalist Rust binary would, of course...
