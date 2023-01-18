From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Wed, 18 Jan 2023 17:57:31 +0000
Message-ID: <184041.c1387484167@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1387484167
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @sternenseemann leaving aside the way it's implemented
> 
> Implementing it in the way I pointed out will ensure that the change is easier to review and easier to maintain going forward. Changes to the template are much easier to read, write and rebase on a future version of Cabal.
> 
> Scrutiny should be applied _before_ merging, as merged stuff has a way of never being fixed.
> 
> > this patch solves the issue, so why wouldn't we merge it to improve the current situation?
> 
> An alternative, which also solves the issue, is, as I pointed out, forcing `enableSeperateBinOutput` off which we could merge until this solution is ready. That is a comparatively very small easy to review change.

`enableSeperateBinOutput` does not solve the issue, for example for https://github.com/cachix/pre-commit-hooks.nix that would mean users have to downloads a few GB instead of a small closure for formatters that come from Haskell (which is quite a few).
