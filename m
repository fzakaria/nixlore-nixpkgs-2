From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Sun, 12 Nov 2023 22:23:02 +0000
Message-ID: <260241.rc1390495288@nixpkgs.nixlore.dev>
In-Reply-To: <260241.patch.1c73ecd3d7fc@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.patch.1c73ecd3d7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1390495288
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1241,6 +1246,13 @@ in
>            noCheck = true; # fsck fails on a r/o filesystem
>          };
>        }
> +      (lib.optionalAttrs setupXbootldr {
> +        "/efi" = {
> +          device = "/dev/disk/by-label/${espFilesystemLabel}";
> +          fsType = "vfat";
> +          noCheck = true; # fsck fails on a r/o filesystem

Why is it RO here?
