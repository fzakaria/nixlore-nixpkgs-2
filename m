From: "auchter" <auchter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypiWirelessFirmware: symlinks for Zero 2W
Date: Thu, 08 Dec 2022 19:39:16 +0000
Message-ID: <205143.c1343262128@nixpkgs.nixlore.dev>
In-Reply-To: <205143@nixpkgs.nixlore.dev>
References: <205143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205143#issuecomment-1343262128
X-GitHub-Login: auchter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the latest upstream version [already has the symlinks](https://github.com/RPi-Distro/firmware-nonfree/blob/bullseye/debian/config/brcm80211/brcm/brcmfmac43436-sdio.raspberrypi%2Cmodel-zero-2-w.bin), so can we just update it?

While those symlinks point to the same file, the names are different than the ones in this PR (`brcmfmac43436` vs `brcmfmac43430b0`). 

The driver's [firmware mapping](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c?h=v5.15.81#n620) doesn't mention 43436 at all. From looking at [the patch that added this entry](https://lore.kernel.org/all/20210804231308.576071-1-mike.rudenko@gmail.com/), it seems like the vendor's naming is a bit inconsistent.

> Also, why is there a bunch of whitespace followed by a pipe at the end of each line?

Whoops, that's from copy-pasting from another vim window. Thanks for catching that: it didn't break my build, and due to the pipe at the end it didn't trigger git-diff's red highlighting of trailing whitespace.
