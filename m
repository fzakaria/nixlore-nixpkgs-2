From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 07 Oct 2023 02:55:22 +0000
Message-ID: <236729.rc1349444000@nixpkgs.nixlore.dev>
In-Reply-To: <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1349444000
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -301,42 +227,103 @@ in
> [...]
> +                # Recursively remove any residual permissions
> +                # given on local+descendant datasets (source, target or target's parent)
> +                # to any currently unknown (hence unused) systemd dynamic users (UID/GID range 61184…65519),
> +                # which happens when a crash has occurred
> +                # during any previous run of a syncoid-*.service (not only this one).
> +                map
> +                  (dataset:
> +                    "+" + pkgs.writeShellScript "zfs-unallow-unused-dynamic-users" ''

The script looks good. I would much rather, though, see it called right after booting (if possible only if the system did not cleanly shut down before?).
If a crash/reboot interrupts the service (and persistent timers are disabled?), it takes a complete timer period until the service runs again, which could be quite a while ...
