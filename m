From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Sun, 11 Dec 2022 17:59:46 +0000
Message-ID: <203171.rc1045273665@nixpkgs.nixlore.dev>
In-Reply-To: <203171.patch.51809df3028a@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev> <203171.patch.51809df3028a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#discussion_r1045273665
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -17,103 +17,151 @@ let
> [...]
> +            machine.crash()
> +            machine.wait_for_unit("multi-user.target")
>              machine.fail("zpool import forcepool")
>              machine.succeed(
> -                "systemctl start zfs-import-forcepool.service",
> -                "mount -t zfs forcepool /tmp/mnt",
> +                "systemctl start forcepool.mount",
> +                "mount | grep forcepool",

I admit I don't actually understand why this change was made 🙃 am I missing something obvious?
