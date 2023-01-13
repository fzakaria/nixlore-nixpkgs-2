From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Fri, 13 Jan 2023 17:05:10 +0000
Message-ID: <210205.c1382143339@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1382143339
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finally tested this, on top of 22.11. I can now observe the desired behavior:
- boot in a low resolution mode
- stage 1 shows the decryption prompt in the "small" 8x16 font
- in stage 2, GPU driver loads and switches to 4k resolution
- font is now Terminus
- when setting a high res mode in the bootloader, the font is also Terminus right from the start

All of this without any font being specified in vconsole.conf.
