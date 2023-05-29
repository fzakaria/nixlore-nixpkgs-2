From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Mon, 29 May 2023 15:40:19 +0000
Message-ID: <234034.rc1209424597@nixpkgs.nixlore.dev>
In-Reply-To: <234034.patch.610f60231fde@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev> <234034.patch.610f60231fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#discussion_r1209424597
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -742,6 +743,40 @@ in
> [...]
> +        mkOption {
> +          type = types.bool;
> +          default = !cfg.useBootLoader;
> +          defaultText = "!cfg.useBootLoader";
> +          description =
> +            lib.mdDoc ''
> +              If enabled, the virtual machine will direct boot the system
> +              by passing the kernel, initrd and relevant parameters to QEMU.

```suggestion
              If enabled, the virtual machine will boot directly into the kernel instead of through a bootloader. Other relevant parameters such as the initrd are also passed to QEMU.
```
