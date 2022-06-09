From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 07:36:26 +0000
Message-ID: <176998.c1150777650@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1150777650
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stepping back a bit, is there a way to run `cabal2nix` on every package in a `cabal.project.freeze` file, using the versions therein?  This amounts to allowing the "rust policy" (version constraints solved independently for each executable/non-library package) in the rare circumstances where it is acceptable.

I realize that this runs strongly against the overall philosophy behind nixpkgs' curated haskell packageset.  However I don't think any other approach is going to yield a long-term robust built-from-source purescript, based on [comments from the purescript developers](https://github.com/purescript/purescript/blob/e4c98bb3e1829862ba0c9c0cec5e82c360ce4d9d/purescript.cabal#L98):

>  NOTE: Please do not edit these version constraints manually. They are   deliberately made narrow because changing the dependency versions in   use can often result in changes in the compiler's behaviour.  The   PureScript compiler is an executable first and foremost, and only incidentally a library, and supporting a wide range of dependencies is   not a goal.

Purescript [appears to be about to do a major upgrade of their dependencies](https://github.com/purescript/purescript/issues/4350), so we might soon enter a brief period where it's possible to build purescript from the same curated set as the rest of nixpkgs' haskell packages.  However purescript deliberately does not do this often, so the happy situation will be brief and purescript will break again at some point.

I do sympathize a bit with purescript here: it's a very large project with a lot of dependencies, and bumping those dependencies at the same rate that `pkgs/top-level/haskell-packages.nix` does would burn up a lot of their time chasing down subtle behavior changes.
