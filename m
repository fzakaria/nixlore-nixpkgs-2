From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/installer/kexec/kexec-boot.nix: move into nixos/lib, expose `kexec` nixos/release.nix
Date: Thu, 09 Jun 2022 17:00:10 +0000
Message-ID: <177010.c1151376078@nixpkgs.nixlore.dev>
In-Reply-To: <177010@nixpkgs.nixlore.dev>
References: <177010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177010#issuecomment-1151376078
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`netboot` is a bit too specific. Both PXE and kexec just build a kernel and initrd that entirely run from inside initrd.

`nixos/modules/installer/netboot/netboot.nix` even copied some of the comments when copying the squashfs/overlayfs bits from `nixos/modules/installer/cd-dvd/iso-image.nix` - see the "to make this a live CD" comment :laughing: 

We might rename `netboot*` with something else, or factor out all these bits into something shared, i don't know. I also don't know about a better name.

I'm not happy with the refactor either. I'll try the alternative approach from https://github.com/NixOS/nixpkgs/pull/177010#issuecomment-1151106562, undoing the move of the code to `nixos/lib`, keeping a `system.build.kexecBoot` attribute, but defining it in`nixos/modules/installer/netboot/netboot.nix`

I'll leave renaming `netboot*.nix` to a later PR.
