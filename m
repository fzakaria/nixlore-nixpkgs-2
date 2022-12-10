From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Sat, 10 Dec 2022 13:22:52 +0000
Message-ID: <203171.rc1045085090@nixpkgs.nixlore.dev>
In-Reply-To: <203171.rc1044953182@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev> <203171.rc1044953182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#discussion_r1045085090
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -24,96 +24,144 @@ let
> [...]
> -        systemd.targets.zfs.wantedBy = lib.mkVMOverride [];
> -        boot.zfs.forceImportAll = true;
> -        # /dev/disk/by-id doesn't get populated in the NixOS test framework
> -        boot.zfs.devNodes = "/dev/disk/by-uuid";
>        };
>  
>        testScript = ''
> +        machine.wait_for_unit("multi-user.target")

@winterqt Previously, it ran `udevadm settle` to wait for the time to format the drive. I find it cleaner to just wait for the system to be booted.
