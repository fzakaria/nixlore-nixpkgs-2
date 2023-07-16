From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Sun, 16 Jul 2023 21:12:54 +0000
Message-ID: <243619.c1637191356@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-1637191356
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for writing this PR!

This is a really really big PR (not your fault; ghc still uses [copy-paste-tweak style instead of switch-on-version style](https://github.com/NixOS/nixpkgs/pull/243607)) in monolithic single-commit form which makes it very hard to review; would you mind breaking it up into a separate commit for each mechanical change (like "search and replace FOO with BAR" or "replace libffi with targetPackages.libffi")?  Then we can focus our review effort on the remaining commits with non-mechanical changes, which should be short and focused.

Also, have you tried building anything that uses Template Haskell?  Last time I tried to get `build,host=x86_64-linux` `target=aarch64-linux` to work using `qemu-user` for Template Haskell, I hit a known GHC bug in their custom linker that caused segfaults.  I can dig up the GHC bug link if you like.

Unfortunately Template Haskell is widely used in the Haskell ecosystem; there are a couple of pervasive dependencies (like Vty) that use it, so everything that uses those needs it.
