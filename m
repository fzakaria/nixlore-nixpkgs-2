From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Mon, 11 Jul 2022 17:53:38 +0000
Message-ID: <146751.c1180698248@nixpkgs.nixlore.dev>
In-Reply-To: <146751@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#issuecomment-1180698248
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have based this PR on a unstable version of a month ago to make sure most packages can be fetched from cache to make testing more convenient. I'll update the PR and resolve conflicts once I have confirmation this works on real hardware.

Thanks @bobvanderlinden for this work. It is working for me - at least following:
```bash
# various LED mode settings
asusctl led-mode ...

# e.g. multi-zone LED mode
asusctl led-mode multi-static -a ff00ff -b ffffff -c 0000ff -d 00ff00

# keyboard brightness
asusctl -k off
asusctl -k low
asusctl -k med
asusctl -k high
```
And:
```
❯ asusctl -s
Supported laptop functions:

AniMe Matrix:
	Anime Matrix control: false

Charge:
	Battery charge limit control: true

Platform profiles:
	platform: true
	fan curves: true

LED:
	Brightness control: true
	Stock LED modes: [Static, Breathe, Strobe, Rainbow, Pulse]
	Multizone LED mode: false
	Per key LED mode: false

ROG BIOS:
	POST sound toggle: false
	Dedicated GFX toggle: false
```
---

I have tested this on top of 71d7a4c037dc4f3e98d5c4a81b941933cf5bf675 commit (current `nixos-22.05` branch), with following hardware:
```
❯ inxi -Mz
Machine:   Type: Laptop System: ASUSTeK product: ROG Strix G513QY_G513QY v: 1.0 serial: <filter> 
           Mobo: ASUSTeK model: G513QY v: 1.0 serial: <filter> UEFI: American Megatrends LLC. v: G513QY.313 date: 07/30/2021 
```
Besides documentation conflicts, I also had to replace `libudev` with `udev` to fix:
```
error: 'libudev' has been renamed to/replaced by 'udev'
```
