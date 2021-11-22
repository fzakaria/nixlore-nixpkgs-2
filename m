From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Mon, 22 Nov 2021 03:31:30 +0000
Message-ID: <145506.c975039706@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-975039706
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from one of the threads:

> Only distro that dont segfault during compiling is ayufans ubu from his repo

It would be interesting to figure out which RAM training is cargo-culted there.

> and patching the image to initialize the clocks at 333 MHz will likely fix things. I'll be giving this a try shortly.

Hmmm... What if I read more...

> It seems patching the SD card was not very difficult.  I downloaded
> 
> rk3328_ddr_333MHz_v1.16.bin
> rk3328_miniloader_v2.46.bin

Oooh...

```diff
-      ./tools/mkimage -n rk3328 -T rksd -d ${rkbin}/rk33/rk3328_ddr_786MHz_v1.13.bin idbloader.img
```

That could be it.

*Assuming this helps*, anything we do won't make matters worse. But maybe there's a way forward for an *alternative build*. It makes no sense to harm perfs on the good machines.

First "trivial" fix to try would be using the 333MHz training blob.

Then, a "better" fix would be to patch the OSS training to do 333MHz... I looked quickly and it looks tricky... I wouldn't call it an OSS training, but more like a few blobby bits into OSS harness.

Note that we **don't need the miniloader**.

* * *

To recap:

 - Default build should use whatever mainline does
 - Provide additional build (or params?) for v2 boards to use proprietary 333MHz training. (Assuming it helps)

We already have the first point done (here, rebased in the other PR). The other would need to be tested, if anyone's up to it.

Hopefully that will help @lopsided98's board too, assuming v2 4GB.

If all of this pans out, it might be warranted to add a note about it on the Pine64 wiki. (And the NixOS on ARM wiki pages.)
