From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Fri, 15 Apr 2022 02:02:05 +0000
Message-ID: <168213.c1099782438@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1099782438
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused about why this is happening, because as far as I can tell `ghc865Binary` is not used for anything except the `bootPkgs` of other ghc derivations. But it's a bit hard to untangle the control flow of `haskell-packages.nix`...

Oh, duh, because ghc uses happy to do parsing.  Sorry, I'm an idiot.

I will keep an eye out for any segfaults involving code compiled by a nixpkgs-compiled version of ghc.  I don't think that's happened yet.

It might be that ghc 8.6.5 is not completely stable on powerpc64le, but later versions are.  In that case we might just have to accept a slightly-flaky bootstrap, since ghc doesn't publish any newer binaries.
