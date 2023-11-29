From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Wed, 29 Nov 2023 15:37:57 +0000
Message-ID: <260241.rc1409475811@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1373702572@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1373702572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1409475811
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -228,9 +228,14 @@ let
>  
>    regInfo = hostPkgs.closureInfo { rootPaths = config.virtualisation.additionalPaths; };
>  
> +  # Optionally configure an XBOOTLDR partition if the corresponding mount point is set.
> +  setupXbootldr = config.boot ? loader && config.boot.loader.systemd-boot.xbootldrMountPoint != null;

From what I can tell, the error is likely because the manual release code only loads a restricted set of modules that does not include the `boot.loader` module.

The solution I can think of is to introduce another config option in `qemu-vm.nix` instead of trying to directly use the config option from `systemd-boot.nix`.

Will need help with a better way if the above is not acceptable.
