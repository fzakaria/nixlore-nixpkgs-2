From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 20:35:03 +0000
Message-ID: <186963.c1219933760@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219933760
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin NixOS activation is done "in stage 2" (but actually somewhere in between stages 1 and 2) when using the traditional scripted initrd. Specifically, it does the switch-root and execs into stage-2-init.sh, which runs activation; then the *real* stage 2 starts by starting systemd. With systemd stage 1, we instead run activation in a chroot during stage 1.

> ```
> nix-repl> nixosConfigurations.nixos-macbook.config.boot.initrd.systemd.contents."/lib/firmware"           
> error: attribute '/lib/firmware' missing
> ```

This is rather concerning regardless of whether the driver is in initrd or not. What specific revision of nixpkgs are you on?

> My weak undertanding of the situation is that, in stage1, the activation script triggers the wifi driver to load, but at this stage (before the pivot_root), the kernel looks for the firmware in the wrong directory.

Activation shouldn't cause any drivers to load. That should be handled by `systemd-modules-load.service`. Given that your `config.boot.initrd.kernelModules` and `config.boot.initrd.availableKernelModules` don't contain the driver, this service shouldn't be loading it in stage 1. So that service in stage 2 *should* be loading it just fine. Confusing...
