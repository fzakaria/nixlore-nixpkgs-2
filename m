From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libomxil-bellagio: Fix -Wstringop-truncation error
Date: Fri, 17 Mar 2023 10:22:34 +0000
Message-ID: <218627.c1473617544@nixpkgs.nixlore.dev>
In-Reply-To: <218627@nixpkgs.nixlore.dev>
References: <218627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218627#issuecomment-1473617544
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looped over the platforms in `nixpkgs#pkgsCross`. This specific build failure happens in `m68k mips64el-linux-gnuabi64 mipsel-linux-gnu musl-power powernv ppc64 ppc64-musl riscv32 riscv64 s390 s390x`, and the warning doesn't appear for arm and x86 platforms.

I've looked at the header file, and the `strncpy` invocation and I can't figure out why the warning is thrown and why there would be a difference for platforms. The Debian bug reporter said as much.

Since this change causes a lot of rebuilds you should target the staging branch.
`
