From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Mon, 12 Dec 2022 09:05:03 +0000
Message-ID: <203171.rc1045558437@nixpkgs.nixlore.dev>
In-Reply-To: <203171.rc1045273707@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev> <203171.rc1045273707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#discussion_r1045558437
X-GitHub-Login: ElvishJerricco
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

If you mean the change from `vdb` to `vdc`, that's because `virtualisation.useBootLoader = true;` adds another disk to the scenario, and the disks we actually want to use become `vdc` and `vdd` instead.

If you mean the `bootctl` command, that's part of why we need `useBootLoader` now. The test better reflects real world operation if some things are done as `specialisation` configurations instead of manually issuing commands to the same effect. This requires boot loader configs that we can set as the default.
