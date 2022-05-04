From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Wed, 04 May 2022 22:33:15 +0000
Message-ID: <168269.rc865437010@nixpkgs.nixlore.dev>
In-Reply-To: <168269.rc864180279@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev> <168269.rc864180279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#discussion_r865437010
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -78,6 +85,95 @@ let
> [...]
> +    if isBool cfgZfs.requestEncryptionCredentials
> +    then "${cfgZfs.package}/sbin/zfs list -rHo name,keylocation,keystatus ${pool}"
> +    else "${cfgZfs.package}/sbin/zfs list -Ho name,keylocation,keystatus ${toString (filter (x: datasetToPool x == pool) cfgZfs.requestEncryptionCredentials)}";
> +
> +  createImportService = { pool, systemd, force, prefix ? "" }:
> +    nameValuePair "zfs-import-${pool}" {
> +      description = "Import ZFS pool \"${pool}\"";
> +      # we need systemd-udev-settle to ensure devices are available

Not sure to be honest. I've been to afraid to try without it :P
