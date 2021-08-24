From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 24 Aug 2021 09:17:23 +0000
Message-ID: <120015.rc694672106@nixpkgs.nixlore.dev>
In-Reply-To: <120015.patch.c6041543853c@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.patch.c6041543853c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r694672106
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-units.nix b/nixos/modules/system/boot/systemd-units.nix
> @@ -3,29 +3,28 @@
> [...]
>    # For some reason, running 'udevadm info --cleanup-db' in initrd causes
>    # LUKS devices to get SYSTEMD_READY=0 in stage 2 (but not other devices)
>    # which prevents LUKS encrypted file systems from being mounted in stage 2.
>    rm $out/system/initrd-udevadm-cleanup-db.service
>  
> +  ln -s ../plymouth-start.service $out/system/initrd.target.wants/plymouth-start.service
> +
> +  rm $out/system/proc-sys-fs-binfmt_misc.automount

Do we have a good advice of developers when to add a line here? Previously units were opt-in and now we have some list of units that we don't want anymore.

For example I could see why we want the random seed in the initrd when unlocking the system using some network interaction that requires cryptography.
