From: "myrheimb" <myrheimb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GRUB 0.97 on a VPS
Date: Tue, 30 Mar 2021 08:25:36 +0000
Message-ID: <117669.c810023895@nixpkgs.nixlore.dev>
In-Reply-To: <117669@nixpkgs.nixlore.dev>
References: <117669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117669#issuecomment-810023895
X-GitHub-Login: myrheimb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time looking into the suggestions from @nh2 and @domenkozar and it seems that [the patch mentioned](https://github.com/NixOS/nixpkgs/issues/117669#issuecomment-808042091) is already included.

First when we set `boot.loader.grub.version = 1;` it will determine which grub package to install here:
https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/nixos/modules/system/boot/loader/grub/grub.nix#L11-L15

So that's `pkgs.grub` which by looking at [search.nixos.org/packages](https://search.nixos.org/packages?channel=20.03&show=grub&from=0&size=50&sort=relevance&query=grub) and clicking on `Source` points to 
https://github.com/NixOS/nixpkgs/blob/nixos-20.03/pkgs/tools/misc/grub/default.nix

If we then look at what's included in `patches` we find that `grub1.patches.nix` is included here:
https://github.com/NixOS/nixpkgs/blob/462c6fe4b115804ea4d5bee7103c0f46ff9f9cfb/pkgs/tools/misc/grub/default.nix#L18

Which as it turns out includes the patch that @domenkozar linked:
https://github.com/NixOS/nixpkgs/blob/d69579b188482caa773e4a6bfb659933dd4cbfa3/pkgs/tools/misc/grub/grub1.patches.nix#L20

Thank you very much for your help so far 🙇
