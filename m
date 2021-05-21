From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Fri, 21 May 2021 00:41:40 +0000
Message-ID: <122130.c845572962@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-845572962
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natto1784 while it won't be "optimal", try adding `<nixpkgs/nixos/modules/profiles/all-hardware.nix>` to your imports.

This is highly likely because of two reasons that it "stays stuck" at "Starting Kernel...".

1. The video driver is not part of stage-1, so there's no way to show anything on the display
2. Some drivers required for USB are not part of stage-1, so it cannot mount the rootfs to continue into stage2

So I suspect that right now it's kind of technically working, but getting stuck unable to continue booting.

As a general debugging note "Stuck at Starting kernel..." *generally* means the kernel has started.
