From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pam: enable unlocking ZFS home dataset
Date: Sun, 30 Apr 2023 08:44:48 +0000
Message-ID: <228956.rc1181191346@nixpkgs.nixlore.dev>
In-Reply-To: <228956.rc1181112680@nixpkgs.nixlore.dev>
References: <228956@nixpkgs.nixlore.dev> <228956.rc1181112680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228956#discussion_r1181191346
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -137,6 +138,7 @@ let
>          "--sysconfdir=/etc"
>          "--localstatedir=/var"
>          "--enable-systemd"
> +        "--enable-pam"

The effect of `--enable-pam` is adding `lib/security/pam_zfs_key.so` which is about 73 KB.
