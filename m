From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2Nix: Use wrapped cabal2nix
Date: Fri, 22 Jan 2021 19:23:18 +0000
Message-ID: <108248.c765633124@nixpkgs.nixlore.dev>
In-Reply-To: <108248@nixpkgs.nixlore.dev>
References: <108248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108248#issuecomment-765633124
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unfortunately quite hard to know _why_ `cabal2nix` falls back to using `nix-prefetch-url`.

`cabal2nix` uses that external command to download the tarball for some Hackage package in case it needs to determine the SHA512 hash of that tarball to put into the expression. These days, that should no longer be necessary because the `cabal-install` database contains all that information, so if you've run `cabal update` at some point, then the necessary hash is known locally already.

There might be other occasions where this command is called, but if I remember correctly then all of those occasions have to do with people trying to generate build instructions for remote git and/or darcs repositories. The code that implements those features is quite complicated, unfortunately, so no-one knows for sure what is going on. :-/
