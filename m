From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Mon, 16 Jan 2023 22:58:27 +0000
Message-ID: <211151.rc1071619683@nixpkgs.nixlore.dev>
In-Reply-To: <211151.rc1071617258@nixpkgs.nixlore.dev>
References: <211151@nixpkgs.nixlore.dev> <211151.rc1071617258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211151#discussion_r1071619683
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -228,20 +228,21 @@ def main() -> None:
>          warnings.warn("NIXOS_INSTALL_GRUB env var deprecated, use NIXOS_INSTALL_BOOTLOADER", DeprecationWarning)
>          os.environ["NIXOS_INSTALL_BOOTLOADER"] = "1"
>  
> +    # flags to pass to bootctl install/update

Ooh, good point. Wonder if there's a better name for it... `bootctl_install_flags` could work, but that would also require a comment explaining that it's passed to both. But I also think `bootctl_flags` is a tiny bit disingenuous? I don't know, maybe I'm nitpicking.
