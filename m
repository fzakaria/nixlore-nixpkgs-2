From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Tue, 05 Jul 2022 15:09:24 +0000
Message-ID: <180222.rc913910550@nixpkgs.nixlore.dev>
In-Reply-To: <180222.rc913768922@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.rc913768922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r913910550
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

Why wait? You'd just create more legacy options.

> I think we should have this option somewhere in a more generic place like `system.build.host.pkgs`

`system.build` is for the actual "outputs" of a config, such as `toplevel` and images.

`host.pkgs` is more of an input, like most options, including `nixpkgs.pkgs`. It just happens to be used in derivations that may produce outputs in `system.build`.

> (although I don't think we can add anything to `system.build`).

I don't think there's a technical limitation. You can even define proper options there nowadays, instead of just config attrs.
