From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: patch client path used in smb share
Date: Fri, 18 Jun 2021 20:19:03 +0000
Message-ID: <92378.rc654659097@nixpkgs.nixlore.dev>
In-Reply-To: <92378.rc649721677@nixpkgs.nixlore.dev>
References: <92378@nixpkgs.nixlore.dev> <92378.rc649721677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92378#discussion_r654659097
X-GitHub-Login: Mic92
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

No. Just use the more appropriate one.
