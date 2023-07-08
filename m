From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Sat, 08 Jul 2023 23:36:15 +0000
Message-ID: <237908.rc1257386367@nixpkgs.nixlore.dev>
In-Reply-To: <237908.rc1257366787@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.rc1257366787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1257386367
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -225,6 +238,11 @@ in
>          plymouth-switch-root-initramfs.wantedBy = [ "halt.target" "kexec.target" "plymouth-switch-root-initramfs.service" "poweroff.target" "reboot.target" ];
>          plymouth-switch-root.wantedBy = [ "initrd-switch-root.target" ];
>        };
> +      # Link in runtime files before starting
> +      services.plymouth-start.preStart = ''
> +        mkdir -p /run/plymouth
> +        ln -sf /etc/plymouth/{plymouthd.defaults,themes,plugins} /run/plymouth/
> +      '';

@SuperSandro2000 `tmpfiles` runs after `local-fs.target`, which is *far* too late for plymouth.
