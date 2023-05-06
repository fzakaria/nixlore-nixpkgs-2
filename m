From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Sat, 06 May 2023 18:16:20 +0000
Message-ID: <229318.rc1186729612@nixpkgs.nixlore.dev>
In-Reply-To: <229318.patch.dbb940f43314@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev> <229318.patch.dbb940f43314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#discussion_r1186729612
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -119,7 +119,14 @@ let
> [...]
> +      requiredBy = if neededForBoot then
> +        (getPoolMounts prefix pool) ++ [ "local-fs.target" ]
> +      else
> +        [ ];
> +      wantedBy = if !neededForBoot then
> +        (getPoolMounts prefix pool) ++ [ "local-fs.target" ]
> +      else
> +        [ ];

See #227208

In that PR, it is changed so that the import service is *always* required by the relevant mount units, and required by `zfs-import.target` instead of `local-fs.target`. Whether or not this will lead to a failed boot when the pool fails to import is then dependent on whether or not the mount is required for boot (i.e. doesn't have the `nofail` option). So I think that PR covers this in a more correct way.
