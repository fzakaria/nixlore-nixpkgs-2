From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: Delegate permissions to parent dataset if target is missing
Date: Sun, 26 Sep 2021 15:50:45 +0000
Message-ID: <138742.rc716223739@nixpkgs.nixlore.dev>
In-Reply-To: <138742.patch.f5f386d297f8@nixpkgs.nixlore.dev>
References: <138742@nixpkgs.nixlore.dev> <138742.patch.f5f386d297f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138742#discussion_r716223739
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -16,16 +16,67 @@ let
> [...]
> +    "-+${toString (pkgs.writeShellScript "zfs-allow-${dataset}" ''
> +      # Here we explicitly use the booted system to guarantee the stable API needed by ZFS
> +
> +      # Run a ZFS list on the dataset to check if it exists
> +      if ${lib.escapeShellArgs [
> +        "/run/booted-system/sw/bin/zfs"
> +        "list"
> +        dataset

Maybe `zfs list` should be made quiet with `2>/dev/null` in order to avoid a "cannot open" message in the log.
