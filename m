From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Wed, 06 Jul 2022 15:10:09 +0000
Message-ID: <180222.rc914959575@nixpkgs.nixlore.dev>
In-Reply-To: <180222.rc913768922@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.rc913768922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r914959575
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

NixOS doesn't need `targetPlatform`, because that's only relevant for compilers. A built system only needs to _run_ on `hostPlatform`. The installation of compilers, especially cross compilers, is better handled on a per project basis and not at the system level.

>  if I'm on aarch64-darwin laptop want to cross-compile aarch64-linux system on x86_64-linux

That you're evaluating on `aarch64-darwin` isn't relevant. Nix already knows it. It will see that it doesn't match the derivation `system` set via `buildPlatform`, and will therefore send the work to your intel box. So this example really only needs the two platform settings, as usual.

> And then we can set `nixpkgs.targetPlatform.system` automatically by `nixos-rebuild build-vm`,

For any semblance of hermeticity and reproducibility, we shouldn't set such important parameters based on which system we're on, with the exception of `nixos-generate-config`, which has this as its explicit goal and can only set the host platform this way. Going from remote builds to cross builds produces a very different build process, often without running any tests.

> I feel like `nixpkgs` would be a better place for this option (or options) than `virtualisation`, but I'm not sure about the naming.

I strongly disagree. We should categorize options by what they are part of, not by their "type". The natural place for things outside the system configuration is _outside the system configuration_. It's bad enough that we've inverted this relation for `virtualisation`, and we should not repeat that for other options unless we have a good reason to.
