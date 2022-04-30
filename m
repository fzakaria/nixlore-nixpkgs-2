From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.boot.biosUsb.x86_64-linux fails on hydra: "cpage out of range (5)"
Date: Sat, 30 Apr 2022 08:22:18 +0000
Message-ID: <170803.c1113947798@nixpkgs.nixlore.dev>
In-Reply-To: <170803@nixpkgs.nixlore.dev>
References: <170803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170803#issuecomment-1113947798
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even in the past weeks the job has been failing occasionally. I usually don't even look into the log anymore unless it failed twice. Locally I don't get an error on the same commit. Once Hydra's queue runner gets fixed, we'll see if it succeeds.

Yes, I completely agree. Let's keep this ticket to track the instability, though.

> Possibly, the `Error 0c00 reading sector` certainly overlaps, and it seems `cpage out of range (5)` is also USB-related. I guess the question now is which is the cause and which is the effect?

Ok, I now think the `cpage out of range (5)` is the cause and the `Error 0c00 reading sector` is the effect: AFAICT what happens is:
* ISOLINUX asks the BIOS to read bzImage (presumably with `int 0x13` or somesuch)
* the BIOS (SeaBIOS) uses USB to get this file from qemu
* qemu [produces the `cpage out of range (5)` error](https://github.com/qemu/qemu/blob/master/hw/usb/hcd-ehci.c#L1197) and aborts the USB transfer
* the BIOS presumably picks up the error and [reports it as 0c00](http://www.ctyme.com/intr/rb-0606.htm#Table234)

So it seems like there is something wonky in the USB communication between SeaBIOS and qemu. I had a bit of a look but the implementations look reasonable on both sides at first glance. I wonder if we could run this test with SeaBIOS debugging enabled, but using a different SeaBIOS was not as simple as adding `bios = "${pkgs.seabios}/Csm16.bin";` to the `biosUsb` test ;). Anyone more well-versed in qemu?
