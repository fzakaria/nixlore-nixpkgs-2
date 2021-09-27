From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 20:12:50 +0000
Message-ID: <135828.c928233770@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928233770
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Too bad we can't just use TianoCore and punt off responsibility...

We ca...

> (not without breaking people's setups anyway)

oh... right...

Though this does kind of show I should continue pushing forward in [making UEFI the default happy path on ARM](https://nixos.wiki/wiki/NixOS_on_ARM/UEFI).

* * *

> So at least they weren't checking the SoC revision before this change

The change is for the ACPI tables; they're doing the equivalent change that a DT-based solution would.

> Assuming the Pi Foundation officially supports this

They don't AFAIK

> it looks like a uboot level hack should be enough here?

Yes, it shows that U-Boot can either

 - Forward the node value from the "innate" DT
 - Hardcode the possible node values and always apply them

Though, now that I think about it, I don't know if the FDT loading has any way for platforms quirks to hook themselves. That will be a "fun" behaviour to implement.
