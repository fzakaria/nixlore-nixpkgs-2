From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: fix broken EFI image builds
Date: Sat, 24 Apr 2021 18:21:18 +0000
Message-ID: <120251.rc619691933@nixpkgs.nixlore.dev>
In-Reply-To: <120251.patch.f20ae954d57f@nixpkgs.nixlore.dev>
References: <120251@nixpkgs.nixlore.dev> <120251.patch.f20ae954d57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120251#discussion_r619691933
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

I don't think we need to restrict adding the block device symlink only for "EFI" setups. Remove the optionalString. In a way, this brings 

And we probably want to do the `mkdir`/ `ln` up a dozen lines, into the `# Some tools assume these exist` block. After all, some tools assume /dev/block/254:1 exists.
