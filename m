From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Tue, 03 May 2022 20:10:40 +0000
Message-ID: <168269.rc864176705@nixpkgs.nixlore.dev>
In-Reply-To: <168269.patch.f989e13983fd@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev> <168269.patch.f989e13983fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#discussion_r864176705
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -58,6 +58,13 @@ let
>    # latter case it makes one last attempt at importing, allowing the system to
>    # (eventually) boot even with a degraded pool.
>    importLib = {zpoolCmd, awkCmd, cfgZfs}: ''
> +    for o in $(cat /proc/cmdline); do
> +      case $o in
> +        zfs_force|zfs_force=1)

Nit: If you're going to support more than one option, then might as well allow `zfs_force=y` as well.
