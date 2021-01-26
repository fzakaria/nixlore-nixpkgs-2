From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shrink the ZFS closure by making mail support optional
Date: Tue, 26 Jan 2021 00:01:58 +0000
Message-ID: <109345.rc564124726@nixpkgs.nixlore.dev>
In-Reply-To: <109345.patch.1ed5b6a28530@nixpkgs.nixlore.dev>
References: <109345@nixpkgs.nixlore.dev> <109345.patch.1ed5b6a28530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109345#discussion_r564124726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -8,8 +8,8 @@
>  , libtirpc
>  , nfs-utils
>  , gawk, gnugrep, gnused, systemd
> -, smartmontools, sysstat, sudo
> -, pkg-config
> +, smartmontools, enableMail ? false
> +, sysstat, sudo, pkg-config

It is not clear for me which packages belong to enableMail.

Edit:

Maybe like this if we only need smartmontools.

```suggestion
, sysstat, sudo, pkg-config
, enableMail ? false, smartmontools
```
