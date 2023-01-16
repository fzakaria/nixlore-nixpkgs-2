From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Mon, 16 Jan 2023 23:03:30 +0000
Message-ID: <211151.rc1071621334@nixpkgs.nixlore.dev>
In-Reply-To: <211151.rc1071617258@nixpkgs.nixlore.dev>
References: <211151@nixpkgs.nixlore.dev> <211151.rc1071617258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211151#discussion_r1071621334
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -228,20 +228,21 @@ def main() -> None:
>          warnings.warn("NIXOS_INSTALL_GRUB env var deprecated, use NIXOS_INSTALL_BOOTLOADER", DeprecationWarning)
>          os.environ["NIXOS_INSTALL_BOOTLOADER"] = "1"
>  
> +    # flags to pass to bootctl install/update

And `flags` was kind of ambiguous now that the scope has changed and `install_and_update_flags` is annoyingly long and...

I am pretty sure there's no obvious win here and we should keep it how it is :)
