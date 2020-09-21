From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Mon, 21 Sep 2020 19:19:42 +0000
Message-ID: <97883.c696318851@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-696318851
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent most of my weekend testing these changes with @samueldr's help on IRC. Here is what I've found:

* U-Boot works fine, no issues there
* `hardware.deviceTree` doesn't work with the traditional bootloader
* Kernel 5.4 works fine on the RPi4, however you **must not** set the `cma` flag, otherwise it fails to find the sd card and everything breaks.
* Kernel 4.9 _should not_ be removed from the tree, as there are a number of RPi-specific things that still rely on that older kernel. The display I use, for example, requires a `dtbo` which simply refuses to load using 5.4.
* Kernel 5.4 should be the default, but users need a mechanism to use the old 4.9 kernel when required.

I am now testing whether `hardware.deviceTree` works using U-Boot + 4.9 kernel
