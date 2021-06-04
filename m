From: "alarixnia" <alarixnia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Fri, 04 Jun 2021 10:02:49 +0000
Message-ID: <125234.c854549047@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-854549047
X-GitHub-Login: alarixnia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, deviating from the target names used by the NetBSD toolchain is a bad idea. xxx-unknown-netbsd is the standard expected format for most (especially 64-bit) NetBSD architectures, but means a.out on older platforms, and changing the meaning of that might be dangerous.

Also, a lot of NetBSD support is missing from upstream binutils. I'm not sure if nixpkgs using upstream binutils over NetBSD binutils for NetBSD targets is the right way to go currently.

This is the list of platforms that use `netbsdelf` (i.e. were historically a.out):

https://github.com/NetBSD/pkgsrc/blob/6cfc9b36c19f5b6b0dd00cdbab1c54c0bd09eb0d/pkgtools/bootstrap-mk-files/files/mods/bsd.own.mk.in#L162

So, `netbsdelf` is the GNU platform for 32-bit arm, sparc, x86, m68k, and vax.
