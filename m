From: "ReneHollander" <ReneHollander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Sat, 13 May 2023 11:17:16 +0000
Message-ID: <229318.rc1192966956@nixpkgs.nixlore.dev>
In-Reply-To: <229318.rc1186729612@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev> <229318.rc1186729612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#discussion_r1192966956
X-GitHub-Login: ReneHollander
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

Ah cool. Didn't consider the ordering before `local-fs.target` to be incorrect in the first place.
The service activation ordering was still a bit weird (but it worked) with my approach, so that explains it.

I removed the service related changes from this PR and have it focus solely on the unlock timeout.
