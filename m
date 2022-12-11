From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Sun, 11 Dec 2022 18:00:05 +0000
Message-ID: <203171.rc1045273707@nixpkgs.nixlore.dev>
In-Reply-To: <203171.patch.51809df3028a@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev> <203171.patch.51809df3028a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#discussion_r1045273707
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -17,103 +17,151 @@ let
> [...]
>  
>          with subtest("boot.zfs.forceImportAll works"):
>              machine.succeed(
>                  "rm /etc/hostid",
>                  "zgenhostid deadcafe",
> -                "zpool create forcepool /dev/vdb1 -O mountpoint=legacy",
> +                "zpool create forcepool /dev/vdc1 -O mountpoint=legacy",
> +                "bootctl set-default nixos-generation-1-specialisation-forcepool.conf",

Or this one, for that matter.
