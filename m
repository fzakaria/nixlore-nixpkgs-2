From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Sun, 02 Jul 2023 23:37:03 +0000
Message-ID: <238154.c1616996263@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1616996263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a very scary hack to change `libgcc`.

Note: this doesn't change `libgcc`'s code, just its build process -- exactly what we are already doing (to *every* package) in `cc-wrapper` and `ld-wrapper`!  People have been using the exact `Makefile` rule above [for over twenty years](https://web.archive.org/web/20170224235700/http://frank.harvard.edu/~coldwell/toolchain/t-linux.diff) to cross-compile gcc without an extra recompile.  It has worked since gcc 3.3!

> Whould be nice to have it upstreamed in some form.

Agree, but that's not going to happen.  AFAICT upstream considers the circular dependency between `gcc` and `glibc` to be a "feature not a bug".  From their perspective circular dependencies are okay and the fact that Nix disallows them is a bug in Nix.
