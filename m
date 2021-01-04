From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Includes the necessary patches for the build in the 5.10 kernel
Date: Mon, 04 Jan 2021 14:14:13 +0000
Message-ID: <108285.c753998058@nixpkgs.nixlore.dev>
In-Reply-To: <108285@nixpkgs.nixlore.dev>
References: <108285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108285#issuecomment-753998058
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for taking this up! If I understand the upstream ticket, correctly the single patch is not sufficient to get full functionality. Fortunately, the changes for 5.10 support have already been added to their subversion repo.
> 
> I suggest picking these official patches instead of only the single one from the ticket description:
> 
> * https://www.virtualbox.org/changeset/87053/vbox
> * https://www.virtualbox.org/changeset/87092/vbox
> * https://www.virtualbox.org/changeset/87074/vbox

No problem, after work I will add the other patches and test again.

> @bryanasdev000
> 
> > I am not sure how to test directly from nixpkgs (without changing NIX_PATH) however, after the patch and a nix-build -A virtualbox I managed to build and check the graphical interface of virtualbox (result/bin/VirtualBox).
> 
> I think this will not use the patched kernel modules. To update your system using a local nixpkgs checkout you can do `nixos-rebuild -I nixpkgs=/your/checkout/... boot` and then reboot. (This boots your system into nixpkgs unstable, so this might or might not be want you want.)

No problem, I like living on the edge, I just hope I don't have to compile a lot lol, and yes after some tests I realized that the result is unable to load any driver (even if this version of virtualbox is already in my env.pkgs).

> I tried your branch and can confirm that:
> 
> * VirtualBox is starting
> * I was able to resume a Windows 10 VM
> * I was able to resume an ArchLinux VM
> 
> Kernel: `Linux nixo-t14s 5.10.4 #1-NixOS SMP Wed Dec 30 10:54:29 UTC 2020 x86_64 GNU/Linux`

Thanks for testing!
