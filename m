From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.gcc13 (and other cross-builds) fail to build due to gcc version mismatch
Date: Mon, 24 Jul 2023 08:15:35 +0000
Message-ID: <244871.c1647430805@nixpkgs.nixlore.dev>
In-Reply-To: <244871@nixpkgs.nixlore.dev>
References: <244871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244871#issuecomment-1647430805
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the main cause is that cross-compiler version used to cross-build `gcc` does not match: cross-building `gcc-13` requires `gcc-13` cross-compiler presence.

Yes.  Unfortunately `pkgsCross` has its own screwy bootstrapping scheme (see `libcCrossChooser`, `glibcCross`, etc).  It really should work by adding extra stages to `stages.nix`, but we have a bunch of assumptions in nixpkgs that there will always be exactly two stages (and no more) after the "native packageset".  These two stages are in `pkgs/stdenv/cross/default.nix`.  If it wasn't for that restriction we could just use an extra copy of exactly the same bootstrap sequence in `pkgs/stdenv/generic`  to build `pkgsCross`.

I started working on this, but getting rid of that "exactly two stages after the native bootstrap completes and no more" assumption is really hard to get rid of.

Anyways, I'm working on this bug; I have an idea for a temporary fix.
