From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sun, 15 Aug 2021 18:44:29 +0000
Message-ID: <130847.r730209519@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#pullrequestreview-730209519
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks great — I was able to compile and flash a firmware for my AVR-based board (`id80/ansi`) with this, but needed to fix some problems (noted in suggestions). The `qmk console` command also works (both for the console messages and for the bootloader connection notifications).

BTW, `handwired/onekey/*` “keyboards” should cover a representative set of supported MCUs and bootloaders, so you can use a command like this for testing whether the build environment works (you don't actually need the hardware for that):
```sh
for k in $(cd "$(qmk env QMK_HOME)"/keyboards && ls handwired/onekey/*/rules.mk | sed 's,/rules\.mk$,,'); do qmk compile -kb "$k" -km default; done
```

Ideally you should also run `qmk flash` for the same set of keyboards and make sure that you get some kind of a “waiting for bootloader” message (in many cases, except mostly the `caterina` bootloader, this actually runs the corresponding flashing tool, so it would fail if the tool is not present); doing this even without the actual hardware could be useful to confirm that all tools are in place.
