From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Wed, 24 Feb 2021 03:36:40 +0000
Message-ID: <114000.c784727743@nixpkgs.nixlore.dev>
In-Reply-To: <114000@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#issuecomment-784727743
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As part of fedora's documentation, they list the planned changes they had to make to GRUB, with a user FAQ.
>
> So it should be perfectly usable with GRUB, if we bring in the required patches (assuming they are not in upstream, since development upstream is not quick).
>
> @worldofpeace am I understanding right that this has only been verified and tested with systemd-boot?
> Note that it is not an issue if it is the case. But it is something to know.

Ah, I should have mentioned. I use GRUB. Ahh, I've never actually noticed https://hansdegoede.livejournal.com/19081.html, but it's good that you mention this. 

It seems particularly difficult to pick through what Fedora does with grub2 https://src.fedoraproject.org/rpms/grub2/tree/rawhide... They have a 301 patch series :grin:  !
A quick find and I spot two patches https://src.fedoraproject.org/rpms/grub2/blob/rawhide/f/0129-Add-auto-hide-menu-support.patch https://src.fedoraproject.org/rpms/grub2/blob/rawhide/f/0170-grub.d-Split-out-boot-success-reset-from-menu-auto-h.patch, so it appears that they have this patched in. It appears from other threads that they have their GRUB done up specifically and there's kernel parameters like the log level etc. that also are being configured.

We should probably split this off as some other tangible sub tasks. I also did just peruse the grub ml archive because I was wondering if they sent these patches upstream, but I'm not very good at that :cat:
