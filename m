From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: fix broken EFI image builds
Date: Sat, 24 Apr 2021 18:22:44 +0000
Message-ID: <120251.rc619692047@nixpkgs.nixlore.dev>
In-Reply-To: <120251.patch.f20ae954d57f@nixpkgs.nixlore.dev>
References: <120251@nixpkgs.nixlore.dev> <120251.patch.f20ae954d57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120251#discussion_r619692047
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -302,9 +302,23 @@ in pkgs.vmTools.runInLinuxVM (
> [...]
>  
> +      ${optionalString (partitionTableType == "efi" || partitionTableType == "hybrid") ''
> +        # remove symlinks required only inside runInLinuxVM again
> +        rm /dev/block/254:1
> +        rmdir /dev/block
> +      ''}
> +
> +

And I believe it would be fine to keep it, no need to remove it.

Makes the script easier to maintain. And the build VM will look the same no matter what.

After all, this emulates what a `udev` like program would have done. It generally won't undo what it does after the bootloader has been installed.
