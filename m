From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Wed, 26 Oct 2022 18:59:06 +0000
Message-ID: <196502.r1157117546@nixpkgs.nixlore.dev>
In-Reply-To: <196502@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#pullrequestreview-1157117546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Background context: there is a tiny compile-time tool shipped with the Linux kernel for manipulating mips relocations.  It includes a Linux-specific header `byteswap.h`, so you can't build this tool on non-Linux buildPlatforms.

The Linux kernel build machinery for `arch/mips` has a lot of annoying quirks and idiosyncracies.  This is one of them.  And it can be hard to get the attention of upstream for merging changes needed to cross-compile Linux from non-Linux.

The problem you discovered should show up for FreeBSD and OpenBSD buildPlatforms as well.

Is there any chance you could adjust your PR to use the [`byteswap.h` from gnulib](https://www.gnu.org/software/gnulib/manual/gnulib.html#byteswap_002eh)?  It exists for situations like this.  And that way the fix will carry over to all the BSDs instead of being Apple-specific.  Gnulib is already packaged in nixpkgs.
