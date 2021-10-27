From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Wed, 27 Oct 2021 06:33:37 +0000
Message-ID: <141596.c952585102@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-952585102
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have time to attempt a fix, but I did see that `lscpu` and `egrep "svm|vmx" /proc/cpuinfo` provide info about virtualisation capabilities of the processor. We can also look at `/sys/devices/virtual/dmi/id/product_name`, which should report the name of a VM Host program if we are virtualised, but then we need a lookup table to figure out what product names indicate virtualisation.

These are all Linux specific too.
