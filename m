From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/separate-debug-info.sh: don't inhibit strip hook
Date: Sun, 07 Aug 2022 20:27:17 +0000
Message-ID: <185537.c1207479738@nixpkgs.nixlore.dev>
In-Reply-To: <185537@nixpkgs.nixlore.dev>
References: <185537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185537#issuecomment-1207479738
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry let me expand on that - specifically https://github.com/NixOS/nixpkgs/pull/164520/files#r846774388.
> 
> It would be really good to handle `.a` files, because otherwise adding `separateDebugInfo` has the danger of being a bomb that leaves unstripped `.a` files in the regular output, massively bloating it.

Note that this PR drops `dontStrip=1` from `separateDebugInfo` to enable automatic `*.a` (and `*.o`) file handling. This makes strip hook and separate-debug hooks both execute and do their job.

I started writing this change as I noticed that `glibc` is not fully stripping `crt*.o` and `libm.a` (and more in cross) files today. It should be fully handling it now.
