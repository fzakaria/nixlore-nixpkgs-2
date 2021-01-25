From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix ar command path in GHC
Date: Mon, 25 Jan 2021 09:51:04 +0000
Message-ID: <110695.c766693562@nixpkgs.nixlore.dev>
In-Reply-To: <110695@nixpkgs.nixlore.dev>
References: <110695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110695#issuecomment-766693562
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout 

> How can I test that this works? What does "not working" look like? Why does this need to be patched?

See #55995. tl;dr: `nix run -f /path/to/nixpkgs haskell.compiler.ghc8103 cabal-install`, then `cabal get unordered-containers-0.2.13.0 && cd unordered-containers-0.2.13.0 && cabal v2-build`. Before applying the fix, there'll be an error message like: `cabal: The program 'ar' is required but it could not be found.`.

> Can you rebase this on the haskell-updates branch as well?

Done. Should I change the PR to target `haskell-updates` instead of `master` as well?

@xaverdh

> Nice, this should resolve #55995 if I am not mistaken?

Yes.
