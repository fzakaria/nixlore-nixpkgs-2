From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramswap.memoryPercent is incorrect or at least misleading
Date: Sun, 16 Nov 2025 19:49:50 +0000
Message-ID: <103106.c3539198198@nixpkgs.nixlore.dev>
In-Reply-To: <103106@nixpkgs.nixlore.dev>
References: <103106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103106#issuecomment-3539198198
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should fix the option description to reflect its true meaning

The `zramswap.memoryPercent` type was improved in https://github.com/NixOS/nixpkgs/pull/444426.

> may as well raise the default value to 100% or even 150%, right?

According to various online benchmarks and the official Linux documentation, performance degrades with excessively large ZRAM:

> There is little point creating a zram of greater than twice the size of memory since we expect a 2:1 compression ratio. Note that zram uses about 0.1% of the size of the disk when not in use so a huge zram is wasteful.
>
> -- ["zram: Compressed RAM-based block devices — The Linux Kernel documentation"](https://docs.kernel.org/admin-guide/blockdev/zram.html#set-disksize)
