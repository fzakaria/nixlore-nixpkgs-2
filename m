From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Mon, 14 Jun 2021 20:37:54 +0000
Message-ID: <126785.c860975715@nixpkgs.nixlore.dev>
In-Reply-To: <126785@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#issuecomment-860975715
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The sources are from 2010. Is it really a good idea to integrate unmaintained software, specially when it aims high availability solutions?

Thanks for bringing up this issue, @markuskowa.

Prior to packaging ucarp and finalizing this PR, I took a look at other distributions.
The following list is a result from the more famous distributions shipping ucarp, fetched by [Repology](https://repology.org/project/ucarp/versions).

- Alpine Linux uses the same tarball, [build script](https://git.alpinelinux.org/aports/tree/main/ucarp/APKBUILD).
- Arch Linux uses the same tarball, [build script](https://github.com/archlinux/svntogit-community/blob/packages/ucarp/trunk/PKGBUILD).
- Debian uses the same version within a [Debianified repository](https://salsa.debian.org/eevans/ucarp/-/blob/master/debian/changelog).
- DragonFly BSD uses an abandoned fork <https://github.com/jedisct1/UCarp>, [package description](https://github.com/DragonFlyBSD/DPorts/blob/master/net/ucarp/pkg-descr).
- Fedora uses the same tarball, [build script](https://src.fedoraproject.org/rpms/ucarp/blob/main/f/ucarp.spec).
- FreeBSD uses the same fork as DragonFly BSD, [package description](https://cgit.freebsd.org/ports/tree/net/ucarp/pkg-descr).
- MacPorts uses the same tarball or at least domain, [build script](https://github.com/macports/macports-ports/blob/master/net/ucarp/Portfile).
- Ubuntu packages the same version, [information](https://launchpad.net/ubuntu/+source/ucarp/).

In a nutshell, most major distributions provide the same software.

Even if the software is old, there are no known security vulnerabilities.
Furthermore, one can find quite recent blog posts about ucarp online.
For the best CARP experience, one should probably use OpenBSD, but ucarp works and is actively used.

For myself, I had a reason to use it and package it for NixOS.
This should be enough as an argument.
