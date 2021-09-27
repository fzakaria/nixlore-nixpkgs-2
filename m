From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 20:56:15 +0000
Message-ID: <135828.c928271152@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928271152
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hints:

 - https://www.raspberrypi.org/documentation/computers/raspberry-pi.html#new-style-revision-codes
 - https://www.raspberrypi.org/documentation/computers/raspberry-pi.html#new-style-revision-codes
 - https://source.denx.de/u-boot/u-boot/-/blob/v2021.07/board/raspberrypi/rpi/rpi.c#L451-456

Comparing some Raspberry Pi 4B identifiers found:

```
  "NOQuuuWuF MMM CCCC PPPP TTTTTTTT RRRR"
0xa03111: "1 010 0000 0011 00010001 0001" 
0xc03111: "1 100 0000 0011 00010001 0001"
0xc03112: "1 100 0000 0011 00010001 0010"
0xd03114: "1 101 0000 0011 00010001 0100"
```

I think here we have that info in the Revision fields. The manufacturers shouldn't matter (they won't), and everything else is the same.

In that U-Boot link they're reading the Type fields.

A new data point would need to be saved for the revision. This data point can then be used in `ft_board_setup`.

Another required patch will be handling of `ft_board_setup` in the generic distro boot, separate but intrinsically linked for our needs.
