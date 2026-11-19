From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: add exportOnShutdown option, set in installer
Date: Thu, 19 Nov 2026 04:50:51 +0000
Message-ID: <590221.rc4624464574@nixpkgs.nixlore.dev>
In-Reply-To: <590221.patch.ad52766345d7@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev> <590221.patch.ad52766345d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221#discussion_r4624464574
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119045051.tz4Iv2KdQqbdO0tXpydIIpwlOUFIm7Xe3j1ZnMxvzEw@z>

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -362,10 +362,14 @@ in
> [...]
> +          If you regularly need to to force import, consider setting
> +          {option}`boot.zfs.exportOnShutdown` instead.
> +
> +          If NixOS fails to boot because it cannot import the root pool, you
> +          should boot with the `zfs_force=1` option as a kernel parameter (e.g.
> +          by manually editing the kernel params via your bootloader). You
> +          should only need to do this if the pool is being imported on a system
> +          with a different hostId without being exported.

See also https://github.com/NixOS/nixpkgs/pull/590151; I made a minimal change to the docs here since it interacts with the new option (and the previous doc was incorrect), but fine to defer to consensus in the linked PR.
