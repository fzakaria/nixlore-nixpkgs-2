From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build-vm-with-bootloader` size + hang regression
Date: Wed, 28 Jun 2023 11:02:58 +0000
Message-ID: <240086.c1611200995@nixpkgs.nixlore.dev>
In-Reply-To: <240086@nixpkgs.nixlore.dev>
References: <240086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240086#issuecomment-1611200995
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [...] and LKL is definitely also a second problem in the whole thing.
> 
> At least for ext4 we can use `mkfs.ext4 -d ./root-directory [...]` instead of lkl/cptofs: [`master`/nixos/lib/make-ext4-fs.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-ext4-fs.nix?rgh-link-date=2023-06-28T09%3A48%3A57Z).
> 
> (I guess ideally there would be only one "make disk image/fs" implementation, but apparently we already have multiple ones in `nixos/lib/make-*.nix`.)

For disk images for VM, we are only using make-disk-image.nix, we could special case for each `fsType` a specific way to build partitions, but keep in mind that we need at least a way to build FAT32 *and* ext4 offline.
