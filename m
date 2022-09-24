From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Sat, 24 Sep 2022 02:48:48 +0000
Message-ID: <168213.c1256840490@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1256840490
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it be acceptable for me update this expression to `patchelf` a binary from Debian?

So I've been struggling with this and it is not really looking like a net win at the moment.

Debian doesn't package anything other than 8.0.1, 8.4.4, 8.8.4, and 9.0.2, so there won't be any meaningful reduction in the bootstrap-chain length.  They don't have 8.10.x binaries, nor 9.4.x.

Trying to get Debian's binaries to work inside nixpkgs is getting pretty ugly.  I had no idea how many places ghc writes absolute paths into its install... and glibc is not really cooperating (missing `GLIBC_PRIVATE` symbols, etc).

I think leaving the flaky 8.6.5 bootstrap is the best we can do unless GHC HQ is willing to post a blessed build of something more recent.
