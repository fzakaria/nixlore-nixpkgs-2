From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help with creating a ZFS-root ARMv7 image
Date: Sat, 12 Dec 2020 16:18:48 +0000
Message-ID: <97639.c743778914@nixpkgs.nixlore.dev>
In-Reply-To: <97639@nixpkgs.nixlore.dev>
References: <97639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97639#issuecomment-743778914
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should put support requests on the Discourse, subreddit, IRC/Matrix or similar, it'll get drowned here. Even I just happened to find this by chance.

I'd recommend you to flash the official aarch64 sd_image onto one storage device, boot it on your device and, from the booted device, format another storage device to your liking and install NixOS just like on an x86 desktop.

Armv7l doesn't have an official binary cache and the inofficial one I know of stopped working 2mon ago, you'd have to build everything.  
Cross compilating NixOS is broken currently, so your options are to either cross compile an older NixOS (probably >6 months, no idea when exactly it broke this year) or build it natively.
Since you've got an aarch64 device, I'd go with the latter; it should be able to run armv7l instructions.
Absolute minimum for RAM is 1GB and that needs lots of zram and even single core builds at some points. It should preferably have >=2GB. It'll be slow (as in, days for a full rebuild) but shouldn't be too horrible as a full rebuild should only be necessary a couple times per month.

Hope that helps.
