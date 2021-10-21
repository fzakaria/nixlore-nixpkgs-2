From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Thu, 21 Oct 2021 07:00:31 +0000
Message-ID: <141076.c948314821@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-948314821
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (probably related to waydroid packaging).
> 
> I did this:
> 
>     * rebuild system with this module and xanmod kernel (5.14.9) (`nixos-rebuild -I nixpkgs=https://github.com/cajum/nixpkgs/archive/waydroid-modules.tar.gz boot`)
> 
>     * sudo waydroid init (downloads lineageos from the internet)
> 
>     * sudo systemctl start waydroid-container.service
> 
>     * sudo waydroid log
> 
> 
> In the log I see this:
> waydroid log excerpt
> 
> It's unclear to me why it's trying to look in the folder `5.14.7`, since I only have a folder `5.14.9-xanmod1-cacule`.
> 
> Modprobing the module myself seems to work fine. Which makes it even weirder, since I would assume that the same modprobe is used on the same kernel...?
> 
> I need to read more documentation to get it up and running further, I guess.

Did you reboot into the Xanmod configuration?
It looks like Xanmod isn't necessary, your kernel might already have ashmem and binder builtin. I assumed that if it's not in `pkgs/os-specific/linux/kernel/*.nix` it would not be shipped... looks like we already had the proper modules and I didn't know about it :)
