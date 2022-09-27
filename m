From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Tue, 27 Sep 2022 12:16:39 +0000
Message-ID: <162137.c1259421234@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1259421234
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone is wondering *why* the patch works:
1. jemalloc detects the vaddr size at compile time using the x86 `cpuid` instruction. For whatever reason, this returns 0 for the vaddr size on Rosetta for... whatever reason. (FB11613345)
2. jemalloc doesn't actually detect/fail to compile when this is 0, *unless* compiling for C++ is enabled, which then throws a C++ 11 bit narrowing error for a constant expression that evaluates to a negative value. `jemalloc-sys`, which rustc uses, disables C++. (I spoke with upstream about this, and I'm going to be submitting a patch to them so compilation at least fails when the vaddr size isn't detected properly.)
