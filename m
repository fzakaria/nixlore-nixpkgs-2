From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Wed, 11 Jan 2023 15:34:07 +0000
Message-ID: <210205.c1378962407@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1378962407
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked it up and it looks like systemd-boot actually uses the firmware's built-in font and text drawing routines, so changing the video mode really is the only way for it to control text size. See https://github.com/systemd/systemd/issues/2750.

That is really unfortunate, but it doesn't really change my opinion on this: it's a *very* hardware-specific setting that may seem like a sane default for readability at the cost of extra mode changes.
In practice, the vast majority of firmware implementations in the wild will be based on edk2, and OEMs are unlikely to change the default font, however the default video mode on bootup is less predictable:
- my Google Pixel Slate (3000x2000, 293 dpi) with vanilla coreboot+edk2 seems to boot at half of native resolution, sd-boot menu is readable
- my 14" Ideapad boots at its native 1080p resolution, no problem here since it doesn't need any scaling to begin with
- my Asus PRIME X570-P desktop board boots at 1024x768, text looks huge on my 4k 32" monitor (but the menu only takes half the height by default). This is apparently commonplace for desktop motherboards. Forcing the native resolution with `consoleMode = "max"` is still readable (density is comparable to the laptop).
- considering the upstream issue, it is apparently common for high resolution laptops to boot at native resolution resulting in hard to read text.

If needed, I can move that commit to a separate PR for further discussion without blocking this one.
