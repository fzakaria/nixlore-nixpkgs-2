From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Wed, 13 Apr 2022 20:20:21 +0000
Message-ID: <168269.rc849865262@nixpkgs.nixlore.dev>
In-Reply-To: <168269.patch.f989e13983fd@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev> <168269.patch.f989e13983fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#discussion_r849865262
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -78,6 +85,80 @@ let
> [...]
> +      mountPoint = fs: escapeSystemdPath (prefix + fs.mountPoint);
> +    in
> +      map (x: "${mountPoint x}.mount") (getPoolFilesystems pool);
> +
> +  createImportService = { pool, systemd, force, prefix ? "" }:
> +    nameValuePair "zfs-import-${pool}" {
> +      description = "Import ZFS pool \"${pool}\"";
> +      # we need systemd-udev-settle until https://github.com/zfsonlinux/zfs/pull/4943 is merged

The linked PR is closed, might be good to update this comment.
