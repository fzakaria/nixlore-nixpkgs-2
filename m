From: "polynomialspace" <polynomialspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qemu-system-x86_64` on `aarch64-darwin` using Rosetta 2?
Date: Thu, 09 Dec 2021 10:15:55 +0000
Message-ID: <148768.c989710526@nixpkgs.nixlore.dev>
In-Reply-To: <148768@nixpkgs.nixlore.dev>
References: <148768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148768#issuecomment-989710526
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my testing, QEMU through Rosetta2 is at best, even slower.

QEMU through Rosetta2 appears to only have one option for acceleration: [TCG](https://wiki.qemu.org/Documentation/TCG) (Intel HAXM is not provided on M1, HVF does not work via Rosetta2), and the overhead of TCG's JIT on top of Rosetta2's JIT results in (what feels like) at least 2-3x worse performance.

There doesn't appear to be a way to disable acceleration altogether, even if you could I doubt it'd run better.

In practice, I've found headless VMs run tolerably via [UTM](https://github.com/utmapp/UTM), graphical VMs were basically unusable until recently, akihikodaki has done some [patchwork](https://gist.github.com/akihikodaki/87df4149e7ca87f18dc56807ec5a1bc5) to get some amount of graphics accel going, I believe some of it's in UTM now, and waiting to get upstreamed to QEMU.
