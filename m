From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Sun, 12 Nov 2023 22:24:26 +0000
Message-ID: <260241.rc1390495484@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1373702572@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1373702572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1390495484
X-GitHub-Login: RaitoBezarius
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

That's not normal, this can happen if you use the value of this inside of a manual-generated value I'd say.
