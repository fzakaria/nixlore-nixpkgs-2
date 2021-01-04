From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: explicit reference to the gawk package
Date: Mon, 04 Jan 2021 21:28:19 +0000
Message-ID: <106751.c754230122@nixpkgs.nixlore.dev>
In-Reply-To: <106751@nixpkgs.nixlore.dev>
References: <106751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106751#issuecomment-754230122
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I missed that change, even though I tried to look for changes including `awk`.

And yeah, we'd need a test for this, but it's not really trivial to test with the way it's currently made.

We'd need the test to run a QEMU VM using u-boot for QEMU, and which also would validate that the size changed for the partition. Since, as you can see, even if we booted that machine it wouldn't have caught this regression!

Though you say `sd-image-aarch64`didn't have this bug, I've seen this be an issue with sd-image-aarch64 for 20.09. Odd.
