From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Sun, 17 Jul 2022 12:36:41 +0000
Message-ID: <180222.rc922827062@nixpkgs.nixlore.dev>
In-Reply-To: <180222.rc913768922@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.rc913768922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r922827062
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

@roberth I didn't mean that `targetPlatform` would be used for stdenv configuration. As you correctly stated, this would make the build result depend on which platform evaluation happens. I only suggested that to use in such places where we need to know which platform the final result (VM or other image) will be running on. That's why I though that it's better to place it outside of `virtualisation` - it could be used in other places, where we want to do some actions with such result on machine that will not be running the system. I understand now that since it would hardly ever be used outside of `virtualisation`, `virtualisation.host` would be a better place for it.
 
Here's more concrete example. I'm using macOS laptop, running aarch64-darwin. I want to be able to verify NixOS configuration for some server locally. On Linux, I can do this using `nixos-rebuild build-vm`, so I want to be able to do the same on macOS. That's why I'm suggesting that `nixos-rebuild build-vm` could provide local system to the NixOS configuration in `virtualisation.host.pkgs` or `virtualisation.host.platform.system`, so that the resulting script can run locally on the system that `nixes-rebuild` has been called on.
