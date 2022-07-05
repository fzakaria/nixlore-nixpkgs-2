From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Tue, 05 Jul 2022 13:59:14 +0000
Message-ID: <180222.rc913833040@nixpkgs.nixlore.dev>
In-Reply-To: <180222.rc913768922@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.rc913768922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r913833040
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -558,10 +560,22 @@ in
>        };
>  
>      virtualisation.qemu = {
> +      pkgs = mkOption {

I'm not sure we should break consistency with `virtualisation.qemu.package` here. `virtualisation` namespace as it is is quite a mess of both "this config as a host" and "this config as a guest" options. I don't think adding another one directly there would be better than keeping everything related to qemu-vm module to `virtualisation.qemu`. Besides, this package set is used only for building and wrapping the qemu binary itself.

If we want to accommodate possibility of building other artefacts from the config (like Docker image, maybe?), I think we should have this option somewhere in a more generic place like `system.build.host.pkgs` (although I don't think we can add anything to `system.build`). I think this would be a part of a separate effort to unify such abstraction across all builders, which is not the aim of this pull request.
