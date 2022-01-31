From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 does not boot with latest kernel from 21.05
Date: Mon, 31 Jan 2022 17:14:28 +0000
Message-ID: <142848.c1026013156@nixpkgs.nixlore.dev>
In-Reply-To: <142848@nixpkgs.nixlore.dev>
References: <142848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142848#issuecomment-1026013156
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aflatter ,

I just noticed that I also cannot boot my PI with any kernel > 5.10.75:
```
... 5.10.90-Image
48859648 bytes read 2023 ms (23 MB/s)
Retrieving file: /boot/.../rpi-3-b.dtb
14254 bytes read in 7 ms (1.9 MB/s)
Moving Image from 0x80000 to 0x200000, end=0x3140000
ERROR: RD image overlaps OS image (OS=0x200000..0x3140000)
```
I suppose somehow the kernel image got too big to fit the memory region before the RD image is to be loaded...
