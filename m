From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Sat, 09 Jan 2021 03:05:03 +0000
Message-ID: <97883.c757085102@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-757085102
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy It seems the issue here happens, too, in a headless situation. And don't worry, I can't reproduce it either, though I'm sure *something* makes the error happen. And thanks for your input, it's useful to know it's not necessarily an 8GB version issue.

Now it'd be nicer if we could figure out what is the issue. It seems that the revision of the board itself doesn't matter, as [@makefu / I] have a 4GB 1.1 board, it works for me, fails for him; both of you [@petabyteboy / @misuzu] have an 8GB board (1.4 obligatory) and works for one of you, fails for the other.

I have personally tested:

 - plugged to an HDMI capture card
 - headless with UART

Both situation didn't produce a "Synchronuous abort". The image booted fine. Though I can confirm that in Linux, something needs to be done for UART to work, one solution is `8250.nr_uarts=1` on the cmdline. I would be willing to bet there are other ways.
