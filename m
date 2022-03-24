From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: allow booting VM with the custom kernel
Date: Thu, 24 Mar 2022 20:52:17 +0000
Message-ID: <165583.rc834717371@nixpkgs.nixlore.dev>
In-Reply-To: <165583.rc834490948@nixpkgs.nixlore.dev>
References: <165583@nixpkgs.nixlore.dev> <165583.rc834490948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165583#discussion_r834717371
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -854,7 +854,7 @@ in
>          "-device virtio-gpu-pci" "-device usb-ehci,id=usb0" "-device usb-kbd" "-device usb-tablet"
>        ])
>        (mkIf (!cfg.useBootLoader) [
> -        "-kernel ${config.system.build.toplevel}/kernel"
> +        "-kernel \${QEMU_KERNEL_${config.system.name}:-${config.system.build.toplevel}/kernel}"

Hi,

Regarding:

> lib.strings.sanitizeEnvironmentVariableName = lib.strings.stringAsChars (x: if builtins.match "[a-zA-Z0-9_]" x != null then x else "_")

`config.system.name` serves as VM name. Therefore it is already sanitised at this stage.

Thanks,
Boris.
