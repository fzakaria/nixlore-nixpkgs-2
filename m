From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: patch client path used in smb share
Date: Fri, 11 Jun 2021 06:27:06 +0000
Message-ID: <92378.rc649721677@nixpkgs.nixlore.dev>
In-Reply-To: <92378.patch.a4cb90bdbd57@nixpkgs.nixlore.dev>
References: <92378@nixpkgs.nixlore.dev> <92378.patch.a4cb90bdbd57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92378#discussion_r649721677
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

If I add `net usershare info` it says https://discourse.nixos.org/t/help-with-samba-usershares-are-currently-disabled/4817
Apart from that it seems working. Do you have anything to improve the test here?
