From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Mon, 06 Mar 2023 07:46:35 +0000
Message-ID: <217249.rc1126043572@nixpkgs.nixlore.dev>
In-Reply-To: <217249@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1126043572
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-simple.nix b/nixos/tests/systemd-initrd-simple.nix
> @@ -7,7 +7,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
>        emergencyAccess = true;
>      };
>      fileSystems = lib.mkVMOverride {
> -      "/".autoResize = true;
> +      "/".autoResize = lib.mkForce true;

This test was broken and was failing due to:
```
[root@nixos:~/nixpkgs]# nix-build -A nixosTests.systemd-initrd-simple
error: The option `nodes.machine.fileSystems."/".autoResize' has conflicting definition values:
       - In `makeTest parameters': true
       - In `/root/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix': false
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
(use '--show-trace' to show detailed location information)
```
