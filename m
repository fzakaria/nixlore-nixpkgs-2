From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: switch to release tarball & fix cross shebang
Date: Sat, 27 Nov 2021 03:24:43 +0000
Message-ID: <147560.c980494083@nixpkgs.nixlore.dev>
In-Reply-To: <147560@nixpkgs.nixlore.dev>
References: <147560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147560#issuecomment-980494083
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Arch Linux

No locales downloaded AFAICT

 - https://github.com/archlinux/svntogit-packages/blob/8e56f8a1898d6da50b0e341af1b8e2378136a893/trunk/PKGBUILD#L84
 - https://github.com/archlinux/svntogit-packages/blob/8e56f8a1898d6da50b0e341af1b8e2378136a893/trunk/PKGBUILD#L141-L142

Confused about that statement.

¯\\\_(ツ)\_/¯

# Debian

Unsure about how to check what it downloads, if anything.

 - https://salsa.debian.org/grub-team/grub/-/blob/4144b27ff6c1e89c276693f086c2663f367e27f1/debian/rules#L349

**EDIT:** Debian does as Ubuntu does (or the other way around)

 - https://salsa.debian.org/grub-team/grub/-/tree/4144b27ff6c1e89c276693f086c2663f367e27f1/debian/po

# Gentoo

Enabled too. Can't seem to find obvious traces of 

 - https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-boot/grub/grub-2.06-r1.ebuild?h=abe655fe66964de0a45e8d0c158bdf3958cdfd1c#n218

There is a big distinction here: it uses the tarball AFAICT:

 - https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-boot/grub/grub-2.06-r1.ebuild?h=abe655fe66964de0a45e8d0c158bdf3958cdfd1c#n44

Maybe the translations were captured in the release. We probably should move the the release tarball in that case; it is the policy to use released tarballs when projects make them.

# Fedora

Situation seems similar:

 - https://src.fedoraproject.org/rpms/grub2/blob/rawhide/f/grub2.spec#_22

Using the release tarball, but can't figure out whether it compiles with or without nls.
