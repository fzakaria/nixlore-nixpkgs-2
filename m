From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Wed, 13 Apr 2022 20:25:32 +0000
Message-ID: <168269.rc849870679@nixpkgs.nixlore.dev>
In-Reply-To: <168269.patch.f989e13983fd@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev> <168269.patch.f989e13983fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#discussion_r849870679
X-GitHub-Login: lovesegfault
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

Why is this needed? I thought it's what udev-settle was for?
