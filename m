From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Sat, 09 Jan 2021 00:27:29 +0000
Message-ID: <97883.c757060911@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-757060911
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing a bit more, with the same build, headless, *actually headless*, HDMI ports both unpopulated, I can say that `8250.nr_uarts=1` makes the serial work, otherwise it "hangs" at "Starting kernel ...".

Looks like this is approx. equivalent to using [uart1-overlay](https://github.com/raspberrypi/linux/blob/31d364af258ff9754a1a9c7d8ea532da962797bd/arch/arm/boot/dts/overlays/uart1-overlay.dts#L27-L32).

Added it to the raspberry pi 4 nixos on arm wiki page.

So I figure that the "no serial console" issue is solved via the command-line parameter, but we still have that odd U-Boot failing to boot. (Until the next stable release, soon enough.)
