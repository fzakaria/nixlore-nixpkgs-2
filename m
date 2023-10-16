From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Mon, 16 Oct 2023 20:57:04 +0000
Message-ID: <241534.c1765262965@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1765262965
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to make my use case less vague: I set this up ~a year ago, so I wouldn't call it 'the olden times', but it is a custom install, based on https://grahamc.com/blog/erase-your-darlings/ , with added Raspberry flavour.

I have uploaded a gist with the (sanitized) version of my configuration and the custom scripts I used, along with the README I keep with it, and a (reduced) diff of my config: https://gist.github.com/SFrijters/665686199c915804f993a4ee4002d33e/ . I hope this retains enough info to be helpful but is small enough to not scare people off.

The firmware update mechanism @sorki mentioned is I think what I expected to happen when I removed the `boot.loader.raspberryPi` part of the configuration and set another bootloader (via the nixos-hardware configuration); the fact that the configuration built just fine but was not picked up was a big surprise for me (and because I was also rather unsure about the original device tree overlays it led me down the wrong path at first).

EDIT: Indeed I boot without SD card, after the initial setup as described in the gist. The system has been working fine, but I do recall it being a bit finicky with respect to actually booting from USB the first time, so I would prefer not to nuke my current setup, even with the supposed reproducibility of my scripts and config.
