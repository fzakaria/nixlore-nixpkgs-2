From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: stdenv.mkDerivation: topologically sorted phases
Date: Tue, 11 Oct 2022 12:51:23 +0000
Message-ID: <189714.c1274640138@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714#issuecomment-1274640138
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose we could explcitly add the pre/post for the default phases. But then we need to remove runHook in existing code. Or somehow detect that it already ran?

By implementing #175605 simultaneously, we get new identifiers like `installCommands` for derivations that are aware of the new convention. Those could be integrated nicely into the new phases.

Derivations that redefine old style phases can get a special treatment: if an old name like `installPhase` is detected, we can short-circuit the implementation of the new phase-based constructs, or not register the new equivalents.

So yes, some compatibility logic will be needed to avoid breakage, while moving to a conceptually simpler control flow and later soft-deprecating the mostly unnecessary concepts like the `installPhase` (etc) behavior and `runHook`.

I'm hesitant to approve of a less ambitious goal like _only_ topologically sorted phases, by itself, because inevitable dependencies on new implementation details will be taken into account in the next step, resulting either in breaking changes or even more compatibility code.
