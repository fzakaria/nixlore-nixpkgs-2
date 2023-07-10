From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Mon, 10 Jul 2023 08:30:55 +0000
Message-ID: <208269.rc1257906897@nixpkgs.nixlore.dev>
In-Reply-To: <208269.rc1257552521@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev> <208269.rc1257552521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#discussion_r1257906897
X-GitHub-Login: ElvishJerricco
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

@Majiir `/etc/fstab` was never the right choice; the systemd tooling wants you to use `root=` and `mount.usr=` on the cmdline. The service `initrd-parse-etc.service` reads `/sysroot/etc/fstab`, and so does the `systemd-fstab-generator`, which is what we're overriding with this environment variable.
