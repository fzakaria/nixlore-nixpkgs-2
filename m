From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphql: remove asserts
Date: Wed, 30 Mar 2022 16:34:19 +0000
Message-ID: <166425.c1083366580@nixpkgs.nixlore.dev>
In-Reply-To: <166425@nixpkgs.nixlore.dev>
References: <166425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166425#issuecomment-1083366580
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I follow this. Do you mean I ought to override graphql too?

Point being, that this is a tool used by us upstream maintainers to let us know when we can remove an override in `configuration-common.nix`. There should of course not be a way for downstream users to trigger this by accident.

> I apply an overlay which picks a new hspec

I see. The problem is that we `assert` a property about another package in this case which is bound to bite someone like you when they start switching out packages. `assert`ing something over itself is okay (since then downstream overrides would also remove the assert when overriding). I'll remove `assert`s like this and try to communicate the issue, so it doesn't happen again.

> and then check every member of the package set, causing the assertion to fail and the program to crash.

As a workaround, I can recommend doing a `lib.filterAttrs (_: v: (builtins.tryEval (v.outPath or null)).success) haskellPackages` beforehand.
