From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Sat, 06 May 2023 18:17:19 +0000
Message-ID: <229318.rc1186729713@nixpkgs.nixlore.dev>
In-Reply-To: <229318.patch.dbb940f43314@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev> <229318.patch.dbb940f43314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#discussion_r1186729713
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -137,14 +144,15 @@ let
> [...]
> +          echo -n "importing ZFS pool \"${pool}\"..."
> +          # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
> +          for trial in `seq 1 60`; do
> +            poolReady "${pool}" && poolImport "${pool}" && break
> +            sleep 1
> +          done
> +          poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
> +        fi

I suppose the point of putting this in an `if` instead of doing `poolImported "${pool}" && exit` is so that if the pool is somehow imported already, the password prompting below won't be skipped? That's probably a good change.
