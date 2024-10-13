From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberrypi 400: eth0: failed to connect to PHY
Date: Sun, 13 Oct 2024 10:06:10 +0000
Message-ID: <183019.c2408913192@nixpkgs.nixlore.dev>
In-Reply-To: <183019@nixpkgs.nixlore.dev>
References: <183019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183019#issuecomment-2408913192
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally upgraded my raspberry pi 400 to nixos-24.05 recently. And I noticed sound was not working. That was because I still had the workaround of `boot.loader.generic-extlinux-compatible.useGenerationDeviceTree = false` in place.

When I removed that setting, sound was working, but the eth0 PHY problem was back.

After upgrading u-boot on the SD (by overwriting the `u-boot-rpi4.bin` on the FIRMWARE partition with a fresh one from nixpkgs) both, audio and network, are up and running.
