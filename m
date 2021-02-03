From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: chroot stage 2 init exists check so symlink resolve
Date: Wed, 03 Feb 2021 21:26:27 +0000
Message-ID: <111802.rc569761074@nixpkgs.nixlore.dev>
In-Reply-To: <111802.rc569738668@nixpkgs.nixlore.dev>
References: <111802@nixpkgs.nixlore.dev> <111802.rc569738668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111802#discussion_r569761074
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -614,10 +614,9 @@ echo /sbin/modprobe > /proc/sys/kernel/modprobe
> [...]
>  # Start stage 2.  `switch_root' deletes all files in the ramfs on the
> -# current root.  Note that $stage2Init might be an absolute symlink,
> -# in which case "-e" won't work because we're not in the chroot yet.
> -if [ ! -e "$targetRoot/$stage2Init" ] && [ ! -L "$targetRoot/$stage2Init" ] ; then
> -    echo "stage 2 init script ($targetRoot/$stage2Init) not found"
> +# current root.  The path has to be valid in the chroot not outside.
> +if ! chroot "$targetRoot" [ -e "$stage2Init" ] ; then
> +    echo "stage 2 init script ($stage2Init under $tagetRoot) not found"

Good catch! I just finished running `shellcheck` and it only reports what you already noticed for the changed lines (there are other issues, but they are on lines I didn't change)
```
In stage-1-init.sh line 619:
    echo "stage 2 init script ($stage2Init under $tagetRoot) not found"
                                                 ^--------^ SC2154: tagetRoot is referenced but not assigned (did you mean 'targetRoot'?).
```

I've force pushed a correct version. Thanks! :+1:
