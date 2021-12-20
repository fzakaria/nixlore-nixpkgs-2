From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages not deterministic
Date: Mon, 20 Dec 2021 10:59:34 +0000
Message-ID: <151347.c997817696@nixpkgs.nixlore.dev>
In-Reply-To: <151347@nixpkgs.nixlore.dev>
References: <151347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151347#issuecomment-997817696
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've seen claims that certain flags can improve the situation, but seemed quite snakeoily to me so far.

Seems like you can [get determinism](https://gitlab.haskell.org/ghc/ghc/-/issues/12935#note_373865) (to an extent at least), but *only* for single threaded builds. Haskell build performance is already worse than we would like, so I don't think it's worth pursuing this (although testing how much worse it'd be might be interesting).

> Putting (haskell set | all sets) in to their own category on r13y would be useful as then users can find actionable packages easier

I guess so, linking to this issue would be good. Note that also packages outside of `haskellPackages`, like `cachix` or `pandoc` are affected by this problem.
