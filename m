From: "kaniini" <kaniini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl as default instead of glibc
Date: Fri, 12 Jun 2020 20:47:54 +0000
Message-ID: <90147.c643476934@nixpkgs.nixlore.dev>
In-Reply-To: <90147@nixpkgs.nixlore.dev>
References: <90147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90147#issuecomment-643476934
X-GitHub-Login: kaniini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FORTIFY_SOURCE isn't implemented in musl,

While it is true that musl itself does not ship with a FORTIFY_SOURCE implementation, Alpine (and other apk distributions) have support for FORTIFY_SOURCE thanks to the work of our toolchain maintainers, actually.  We believe it to be of higher quality than the glibc one.

But Nix's userbase is probably best off staying with glibc because there are a number of differences (even with layering other libraries on top) between musl and glibc environments, and in general, the folks maintaining the musl ecosystem at large don't wish to evolve the environment into a glibc clone.
