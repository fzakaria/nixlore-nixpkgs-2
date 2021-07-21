From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Wed, 21 Jul 2021 22:13:10 +0000
Message-ID: <120015.c884533334@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#issuecomment-884533334
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, I'm very happy to see someone picking this up. systemd-in-initrd will solve many long-standing issues.

Some questions:

Can you elaborate on what `make-initrd-ng` is doing? Wondering if we need to write that in rust, or if a bash script might be more readable.

As for the apporach of not using the closure-info, but synthesizing and patchelf'ing something FHS-y: It seems to be very likely people might want to add their own services/port over some of the existing functionality into the initrd. I wonder if that approach will make this way more complicated, and how chasing dependencies (and the interface for it will look like).

I couldn't find the issue I discovered this in, but at least for sytemd-makefs, systemd-growfs etc., `mkfs.*` and `mount` should just be picked up from $PATH - so if we extend `$PATH` in that unit file to whatever binaries we have support enabled for, this should work without patching binaries.
