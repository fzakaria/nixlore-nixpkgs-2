From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Sun, 09 Jul 2023 22:24:10 +0000
Message-ID: <208269.rc1257552521@nixpkgs.nixlore.dev>
In-Reply-To: <208269.patch.14b77582da46@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev> <208269.patch.14b77582da46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#discussion_r1257552521
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -328,7 +331,9 @@ in
>          )}
>        '';
>  
> -    boot.initrd.systemd.contents."/etc/fstab".source = initrdFstab;
> +    boot.initrd.systemd.storePaths = [initrdFstab];
> +    boot.initrd.systemd.managerEnvironment.SYSTEMD_SYSROOT_FSTAB = initrdFstab;
> +    boot.initrd.systemd.services.initrd-parse-etc.environment.SYSTEMD_SYSROOT_FSTAB = initrdFstab;

@ElvishJerricco Could you share the reason for removing `/etc/fstab` from the initrd filesystem? I found that this broke one of my custom initrd units, which had a `mount <mountpoint>` line. I have a workaround, but I'm curious to understand the reason for this change so that I can choose the best workaround in my config.
