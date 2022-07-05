From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Tue, 05 Jul 2022 12:59:11 +0000
Message-ID: <180222.rc913768922@nixpkgs.nixlore.dev>
In-Reply-To: <180222.patch.04648b8dcf42@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.patch.04648b8dcf42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r913768922
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -558,10 +560,22 @@ in
>        };
>  
>      virtualisation.qemu = {
> +      pkgs = mkOption {

This is not a property of qemu, but of the host. I'd suggest `virtualisation.host.pkgs` instead of `virtualisation.qemu.pkgs`. It matches the description better, and also aligns with `hostPkgs` in https://github.com/NixOS/nixpkgs/pull/176557

-----

_Thoughts_

The homonymy with `nixpkgs.hostPlatform` is unfortunate, but I don't think we can use another term than `host`. `hypervisor` is too specific (it would be nice for the option to be usable in a container-based setting). `monitor` is just worse.
At least the `virtualisation` prefix gives a clue to resolve the ambiguity, so it seems that `virtualisation.host.pkgs` is the best we can do.

(As a side note, arguably the host isn't part of the system, but it's a little late to backtrack on the `virtualisation.qemu.package` option, which is also a host property.)
