From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cc <file> -o /dev/null` fails on aarch64-darwin
Date: Mon, 08 Aug 2022 11:10:16 +0000
Message-ID: <154203.c1207985745@nixpkgs.nixlore.dev>
In-Reply-To: <154203@nixpkgs.nixlore.dev>
References: <154203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154203#issuecomment-1207985745
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this issue while trying a cctools upgrade myself. The PR for that is here: https://github.com/NixOS/nixpkgs/pull/185656

> 1. The less-hacky way to fix this is probably updating cctools-port, since it looks like they've made progress on signing (especially the now-merged https://github.com/tpoechtrager/cctools-port/pull/114)

Unfortunately, this change causes segfaults when using `strip` on non-binaries, which Nix does a lot. So the upgrade I did is up to the commit right before it. I didn't attempt a fix, only left a comment there.

> 4. Andrew has some WIP towards this end already, visible in https://github.com/NixOS/nixpkgs/compare/master...thefloweringash:cctools-update

I read over this before starting. Would've saved some time. 🤦‍♂️ Good thing we ended up doing much of the same.
