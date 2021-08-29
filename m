From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sun, 29 Aug 2021 23:56:36 +0000
Message-ID: <120015.rc698091091@nixpkgs.nixlore.dev>
In-Reply-To: <120015.rc694672106@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.rc694672106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r698091091
X-GitHub-Login: ElvishJerricco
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

These services were simply the ones that created errors during boot. I didn't spend much time trying to figure out why they caused errors.
