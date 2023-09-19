From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope w/ steam (and steam-gamescope) don't work
Date: Tue, 19 Sep 2023 22:29:47 +0000
Message-ID: <255787.c1726626083@nixpkgs.nixlore.dev>
In-Reply-To: <255787@nixpkgs.nixlore.dev>
References: <255787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255787#issuecomment-1726626083
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @PedroHLC, following up from our Matrix chat, I've not had any success yet.

I've tried:
- removing the color management flag
- removing the HDR flag
- booting with a "regular" (aka non-HDR-patched) kernel
- adding `--prefer-vk-device "1002:73ef"`

context:
```
❯ lspci -nnvvv | grep 6700S
pcilib: Error reading /sys/bus/pci/devices/0000:00:08.3/label: Operation not permitted
03:00.0 VGA compatible controller [0300]: Advanced Micro Devices, Inc. [AMD/ATI] Navi 23 [Radeon RX 6650 XT / 6700S / 6800S] [1002:73ef] (rev c2) (prog-if 00 [VGA controller])
```

and it's still giving the same result.

Something else I noticed: when I start `gamescope ...` the screen goes black (looks like the laptop is off, really) and it stays that way until I press any key on the keyboard and then it seems to immediately finishing crashing and returns to the TTY.
