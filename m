From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Tue, 03 May 2022 20:06:30 +0000
Message-ID: <168269.rc864166721@nixpkgs.nixlore.dev>
In-Reply-To: <168269.rc849870679@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev> <168269.rc849870679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#discussion_r864166721
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -78,6 +85,80 @@ let
> [...]
> +        # See comments at importLib definition.
> +        zpoolCmd = "${cfgZfs.package}/sbin/zpool";
> +        awkCmd = "${pkgs.gawk}/bin/awk";
> +        inherit cfgZfs;
> +      }) + ''
> +        poolImported "${pool}" && exit
> +        echo -n "importing ZFS pool \"${pool}\"..."
> +        # Loop across the import until it succeeds, because the devices needed may not be discovered yet.

udev-settle ensures that all pending udev events have been processed. It does _not_ trigger any logic to wait for all hardware probing to finish, etc. On PCs this rarely makes a difference, but when I wrote this, it was to deal with a server-class motherboard that wouldn't finish probing HDDs (and passing them to the OS) until _a minute and a half after the kernel had booted_.

This is not unusual for servers, as I understand it.

In other words:

- This code is untestable on any hardware you're likely to own. Or which I own, for that matter. The C2750 is far too slow to use now.
- If we get it wrong, then a rare few users will be very sad. These are the exact same users most likely to care about reliability.
