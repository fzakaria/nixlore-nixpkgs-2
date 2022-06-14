From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: put findutils in nativeBuildInputs explicitly
Date: Tue, 14 Jun 2022 21:30:07 +0000
Message-ID: <177682.c1155730371@nixpkgs.nixlore.dev>
In-Reply-To: <177682@nixpkgs.nixlore.dev>
References: <177682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177682#issuecomment-1155730371
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems sensible to me. Other packages may run into this as well, maybe.

This is a general gripe that I have with nixpkgs' busybox expression.  It is the reason why I submitted #161007.

A long-term fix would be to have busybox's symlinks moved to a separate derivation.  So the outpath of `busybox` would contain only `bin/busybox` and the outpath of `busybox-symlinks` would have all the `bin/find -> $busybox/bin/busybox` stuff.

The idea here is:

* You don't put `busybox-symlinks` into `nativeBuildInputs` unless you really want it to clobber coreutils/findutils/etc, which I'm pretty sure is never what you want.
* You can add `busybox-symlinks` to `buildInputs` if the software being built expects to find `busybox`-provided utilities (e.g. `sh`) at runtime (for example, recent versions of `nix`).
* You can also add `busybox-symlinks` to your `$PATH` if you want busybox to be your  shell/coreutils/findutils/etc -- for example when building initrds, or in the "nixpkgs bootloader" I write into my SPI flash along with coreboot.
