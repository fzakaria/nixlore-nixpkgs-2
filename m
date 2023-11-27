From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 27 Nov 2023 23:29:19 +0000
Message-ID: <257525.rc1406892603@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1405431950@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1405431950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1406892603
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -71,20 +81,24 @@ let
> [...]
>      let iface = "virtio";
>          isEfi = bootLoader == "systemd-boot" || (bootLoader == "grub" && grubUseEfi);
>          bios  = if pkgs.stdenv.isAarch64 then "QEMU_EFI.fd" else "OVMF.fd";
>      in if !isEfi && !pkgs.stdenv.hostPlatform.isx86 then ''
>        machine.succeed("true")
>      '' else ''
> +      import subprocess
> +      tpm_folder = os.environ['NIX_BUILD_TOP']

Also, I think the `swtpm` invocation is killed when the vm reboots, which it does multiple times in these tests.
