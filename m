From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub-install: locale directory doesn't exist
Date: Wed, 23 Jun 2021 14:17:04 +0000
Message-ID: <125491.c866875484@nixpkgs.nixlore.dev>
In-Reply-To: <125491@nixpkgs.nixlore.dev>
References: <125491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125491#issuecomment-866875484
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if my case is related, but I had the same error after `sudo nixos-rebuild --upgrade boot`:
> 
> ```
> updating GRUB 2 menu...
> installing the GRUB 2 boot loader on /dev/sda...
> Installing for i386-pc platform.
> /nix/store/18n04zvcv8zgysjbh2km6waxy77l2kx0-grub-2.06-rc1/sbin/grub-install: warning: cannot open directory `/nix/store/18n04zvcv8zgysjbh2km6waxy77l2kx0-grub-2.06-rc1/share/locale': No such file or directory.
> Installation finished. No error reported.
> ```
> 
> The overall install didn't error. Attempting to reboot, it would be unable to boot:
> `error: symbol grub_calloc not found. Entering resque mode...`

I was bitten by the same. I'm not sure the locale error is related to the second one? 

But the `grub_calloc` issue is quite severe (I just lost hours on it because it happened on a remote server which boots very slowly on a web-mounted rescue iso), and I could only get my system running again by reverting to `20.09`.
I'd propose to throw out the new `grub` version (`2.06-rc1`) for now.

I can't do GPT, because the system only has a *legacy* BIOS (no UEFI), it appears that this is the reason this issue has flown under the radar?

Same error referenced [here](https://askubuntu.com/questions/1263125/how-to-fix-a-grub-boot-error-symbol-grub-calloc-not-found), it appears to be an issue with the grub package itself.

EDIT: since OP defined a "parallel" but much less severe bug, I made a new report here: https://github.com/NixOS/nixpkgs/issues/127925
