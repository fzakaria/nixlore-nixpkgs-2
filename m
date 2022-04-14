From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Thu, 14 Apr 2022 15:31:50 +0000
Message-ID: <168269.rc850564427@nixpkgs.nixlore.dev>
In-Reply-To: <168269.rc849865262@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev> <168269.rc849865262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#discussion_r850564427
X-GitHub-Login: ElvishJerricco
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

Yea. Should probably leave the link, since it would be good for someone to actually finish that PR, but its status should be reflected.
