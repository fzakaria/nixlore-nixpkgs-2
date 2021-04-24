From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: fix broken EFI image builds
Date: Sat, 24 Apr 2021 20:35:26 +0000
Message-ID: <120251.rc619706681@nixpkgs.nixlore.dev>
In-Reply-To: <120251.rc619691933@nixpkgs.nixlore.dev>
References: <120251@nixpkgs.nixlore.dev> <120251.rc619691933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120251#discussion_r619706681
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -302,9 +302,23 @@ in pkgs.vmTools.runInLinuxVM (
> [...]
>  
> +
> +      ${optionalString (partitionTableType == "efi" || partitionTableType == "hybrid") ''
> +        # This is needed for systemd-boot to find ESP from inside runInLinuxVM
> +        mkdir /dev/block
> +        ln -s /dev/vda1 /dev/block/254:1
> +      ''}
> +

This is in the VM that is used to build the derivation. Not on the system that will be running.

The build VM is not booted into a "full" system. Just enough to have a kernel and an environment to run commands as root or requiring kernel module involvement.

And yes, a component of the system is missing (by design of `runInLinuxVM`), udev isn't running to set things up.
