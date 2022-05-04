From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Wed, 04 May 2022 22:32:59 +0000
Message-ID: <168269.rc865436898@nixpkgs.nixlore.dev>
In-Reply-To: <168269.rc864176705@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev> <168269.rc864176705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#discussion_r865436898
X-GitHub-Login: ElvishJerricco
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

Fair enough
