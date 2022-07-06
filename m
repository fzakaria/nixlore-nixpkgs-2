From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Wed, 06 Jul 2022 08:48:28 +0000
Message-ID: <180222.rc914583942@nixpkgs.nixlore.dev>
In-Reply-To: <180222.rc913768922@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.rc913768922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r914583942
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

I actually didn't know about `nixpkgs.pkgs` at all. It looks like we already have `hostPlatform` and `buildPlatform` there. Maybe we should also have `nixpkgs.targetPlatform` and `nixpkgs.targetPkgs` or something like this? It would keep the terminology consistent with cross-compilation.

Then if I'm on aarch64-darwin laptop want to cross-compile aarch64-linux system on x86_64-linux and run it in VM, I will have:

```
nixpkgs.hostPlatform.system = "aarch64-linux";
nixpkgs.buildPlatform.system = "x86_64-linux";
nixpkgs.targetPlatform.system = "aarch64-darwin";
```

And then we can set `nixpkgs.targetPlatform.system` automatically by `nixos-rebuild build-vm`, for example, and use it for any future additions like `nixos-rebuild build-docker-image`.

I feel like `nixpkgs` would be a better place for this option (or options) than `virtualisation`, but I'm not sure about the naming. The meaning of these terms in cross-compiling space always confuses me.
