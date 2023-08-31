From: "serpent213" <serpent213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.11 GUI install on Pinebook Pro fails due to read-only efivarfs / bootctl SIGSEGV
Date: Thu, 31 Aug 2023 11:04:05 +0000
Message-ID: <219330.c1700831064@nixpkgs.nixlore.dev>
In-Reply-To: <219330@nixpkgs.nixlore.dev>
References: <219330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219330#issuecomment-1700831064
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even more success using Grub:

![IMG_4117](https://github.com/NixOS/nixpkgs/assets/106662/f5ddd3f5-5409-4fbe-a028-f30ad02682a8)

![IMG_4116](https://github.com/NixOS/nixpkgs/assets/106662/815bc054-4b31-42eb-b0cc-4485d2e8f0e8)

It cannot find the NVMe, I guess. I added `noquiet` and `debug` to the kernel cmdline via Grub but that didn’t yield any more details.

I read there might be issues with s2ram when booting from NVMe. Is that a thing? Might it be better to load the kernel from eMMC?

Edit: Should be `initrd.kernelOptions`, but no difference.
