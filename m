From: "LongHairedHacker" <LongHairedHacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Sun, 08 Dec 2024 23:12:05 +0000
Message-ID: <154163.c2526430176@nixpkgs.nixlore.dev>
In-Reply-To: <154163@nixpkgs.nixlore.dev>
References: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-2526430176
X-GitHub-Login: LongHairedHacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say the `__aeabi_uldivmod` is a different issue. I ran into the same issue when trying to compile the kernel for the Pi 1 (`armv6l-linux`) using the `nixos-24.11` branch.
Problem here seems to be that the kernel module is trying to do a 64bit division on a 32bit cpu. That has to be done in software, but the linker can't find the function/symbol actually implementing it.

It's also not necessarily new. 
https://discourse.nixos.org/t/nixos-on-raspberry-pi-zero-w/38018/28
Somebody had the same problem back in march.
Also I encountered the same thing with my Pi1 on 24.05. Never figured out a fix, 
replaced most of the hardware I had with newer Pis.
