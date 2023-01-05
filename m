From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ioquake3: fix binaries installation location; bump version
Date: Thu, 05 Jan 2023 14:00:47 +0000
Message-ID: <209008.c1372250261@nixpkgs.nixlore.dev>
In-Reply-To: <209008@nixpkgs.nixlore.dev>
References: <209008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209008#issuecomment-1372250261
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Provide a symlink in `postInstall` to support both?

My preference is to stick with what ioquake3 documents -- i.e. keep the architecture suffix.
 * [Players Guide](https://ioquake3.org/help/players-guide/)
 * [Sys Admin Guide](https://ioquake3.org/help/sys-admin-guide/)

It's ugly but it's documented. ;-) It's also what we do already.

That said, [Debian](https://packages.debian.org/bullseye/amd64/ioquake3/filelist), [Ubuntu](https://packages.ubuntu.com/kinetic/amd64/ioquake3/filelist), and [Arch](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ioquake3-git) all install binaries without an architecture suffix.

I'd rather take a position rather than do both with symbolic links. Having - or not having - the architecture suffix on binaries is an option already supported by the package's installer. Doing both involves unaesthetic code like `ln -s $out/bin/ioquake3.* $out/bin/ioquake3`. Not great. Not terrible.
