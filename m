From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Device-Tree-Overlays broke with linux 5.17 due to some dts w/o compatible
Date: Mon, 18 Apr 2022 11:54:26 +0000
Message-ID: <166114.c1101342077@nixpkgs.nixlore.dev>
In-Reply-To: <166114@nixpkgs.nixlore.dev>
References: <166114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166114#issuecomment-1101342077
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the above `.dts` files. In a comment, they are marked as "Device Tree fragment".

I did a bit of digging. https://lore.kernel.org/lkml/1502831736-28282-1-git-send-email-trini@konsulko.com/ seems to suggest that there'll be more device tree fragments coming into the kernel:

> Second, I think this is out of step with how a lot of overlay usage will
occur.  My thinking is that with maximally useful overlays being
available in mainline, lots of use-cases that we have today that result
in a number of DTS files being included can become just overlays.  This
is true in terms of not only evaluation kits but also when these systems
are turned into custom hardware.  This is even more true for SoM based
systems where a physical widget would be a SoM + carrier overlay +
custom parts overlay.  These cases are going to be resolved with
overlays being applied outside of the kernel.

I checked the kernel Makefile tooling, and it seems it'll now create `.dtb` files with these overlays applied. I wonder why `fdtget` doesn't return the compatible string for these?
