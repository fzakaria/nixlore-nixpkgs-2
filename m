From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.fontbhlucidatypewriter100dpi: gentoo says it's public domain, nixpkgs says it's unfree - who's right?
Date: Tue, 27 Apr 2021 19:25:37 +0000
Message-ID: <99014.c827859023@nixpkgs.nixlore.dev>
In-Reply-To: <99014@nixpkgs.nixlore.dev>
References: <99014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99014#issuecomment-827859023
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj AFAICT the license for the Lucida Typewriter fonts are supposed to be the same as those for the plain Lucida fonts. Note that the Lucida Typewriter copyright lines are found in the license text of the latter. I'm not really sure why these are in different repositories, nor how this was laid out when they were in previous version control systems.

[gitlab.fd.o/xorg/font/bh-lucidatypewriter-75dpi@master/COPYING](https://gitlab.freedesktop.org/xorg/font/bh-lucidatypewriter-75dpi/-/blob/master/COPYING)
[gitlab.fd.o/xorg/font/bh-lucidatypewriter-100dpi@master/COPYING](https://gitlab.freedesktop.org/xorg/font/bh-lucidatypewriter-100dpi/-/blob/master/COPYING)
[gitlab.fd.o/xorg/font/bh-75dpi@master/COPYING](https://gitlab.freedesktop.org/xorg/font/bh-75dpi/-/blob/master/COPYING)
[gitlab.fd.o/xorg/font/bh-100dpi@master/COPYING](https://gitlab.freedesktop.org/xorg/font/bh-100dpi/-/blob/master/COPYING)

I would also note that the Debian package for these isn't marked as non-free: [[package]](https://packages.debian.org/sid/xfonts-75dpi) [[copyright]](https://metadata.ftp-master.debian.org/changelogs//main/x/xfonts-75dpi/xfonts-75dpi_1.0.4+nmu1.1_copyright)

I found a mailing list entry from the package maintainer: https://lists.debian.org/debian-x/2017/03/msg00145.html

Specifically the argument is that since these are bitmap fonts, they're not copyrightable anyway. I would probably trust Debian on this, since they have one of the most hardcore positions on licensing.

I also found [RH#317641](https://bugzilla.redhat.com/show_bug.cgi?id=317641) where Red Hat audited the licenses of all the X.org/X11 fonts they were packaging. Lucida Typewriter was not removed, even though Luxi (also made by B&H, and the successor to Lucida) was. The distinction here is that Luxi are TTF, not bitmap fonts, and thus count as code, which is copyrightable. I ANAL, but this matches up with my understanding of US copyright law and typefaces. As such, I'm going to create a PR to change this. I would also note that `xorg.fontbhlucidatypewriter75dpi` being marked as unfree breaks tightvnc, tigervnc, and possibly some other packages depending on it, which is how I came across this issue in the first place.
