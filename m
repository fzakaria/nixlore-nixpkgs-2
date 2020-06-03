From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: retry mounting ZFS root a few times
Date: Wed, 03 Jun 2020 13:58:26 +0000
Message-ID: <89353.rc434588012@nixpkgs.nixlore.dev>
In-Reply-To: <89353.patch.e2341359953d@nixpkgs.nixlore.dev>
References: <89353@nixpkgs.nixlore.dev> <89353.patch.e2341359953d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89353#discussion_r434588012
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -370,12 +370,13 @@ mountFS() {
> [...]
>  
> -    # For CIFS mounts, retry a few times before giving up.
> +    # For ZFS and CIFS mounts, retry a few times before giving up.
>      local n=0
>      while true; do
>          mount "/mnt-root$mountPoint" && break
> -        if [ "$fsType" != cifs -o "$n" -ge 10 ]; then fail; break; fi
> +        if [ \( "$fsType" != cifs -a "$fsType" != zfs \) -o "$n" -ge 10 ]; then fail; break; fi

I assume upstream does not have this problem because they use `zpool import` instead of mount: https://github.com/openzfs/zfs/blob/master/contrib/dracut/90zfs/mount-zfs.sh.in#L59
