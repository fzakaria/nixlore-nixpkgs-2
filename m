From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: retry mounting ZFS root a few times
Date: Thu, 04 Jun 2020 12:33:40 +0000
Message-ID: <89353.rc435217295@nixpkgs.nixlore.dev>
In-Reply-To: <89353.rc434588012@nixpkgs.nixlore.dev>
References: <89353@nixpkgs.nixlore.dev> <89353.rc434588012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89353#discussion_r435217295
X-GitHub-Login: wizeman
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

No, they use `zpool import` to import/open the pool (like we do) but then they also mount the dataset/filesystem (like we do), see https://github.com/openzfs/zfs/blob/99b281f1ae3833826b4e3cee4126a4ea5e6de987/contrib/dracut/90zfs/mount-zfs.sh.in#L80 and https://github.com/openzfs/zfs/blob/99b281f1ae3833826b4e3cee4126a4ea5e6de987/contrib/dracut/90zfs/zfs-lib.sh.in#L76

Note that upstream doesn't retry mounting like I am doing here, and for sure `mount` returning `Device or resource busy` sporadically while mounting the root filesystem like in #25383 seems like a bug in ZFS (which I'm not sure has been fixed), but I think it doesn't hurt to do what I'm doing: it will fix the boot failure in case the bug resurfaces again, while only making the boot hang 10 seconds later in case there is a real mount problem.
