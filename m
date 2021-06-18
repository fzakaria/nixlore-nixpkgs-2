From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: patch client path used in smb share
Date: Fri, 18 Jun 2021 17:39:10 +0000
Message-ID: <92378.rc654590449@nixpkgs.nixlore.dev>
In-Reply-To: <92378.patch.a4cb90bdbd57@nixpkgs.nixlore.dev>
References: <92378@nixpkgs.nixlore.dev> <92378.patch.a4cb90bdbd57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92378#discussion_r654590449
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -60,6 +76,8 @@ let
>              "zfs create -o mountpoint=legacy rpool/root",
>              "mount -t zfs rpool/root /tmp/mnt",
>              "udevadm settle",
> +            "zfs set sharesmb=on rpool/root",
> +            "smbclient -NL localhost",

```suggestion
            "zfs create -o mountpoint=legacy rpool/root",
            # shared datasets cannot have legacy mountpoint
            "zfs create rpool/shared_smb",
            "mount -t zfs rpool/root /tmp/mnt",
            "udevadm settle",
            # wait for samba services
            "systemctl is-system-running --wait",
            "zfs set sharesmb=on rpool/shared_smb",
            "zfs share rpool/shared_smb",
            "smbclient -gNL localhost | grep rpool_shared_smb",
```
