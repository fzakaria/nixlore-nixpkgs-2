From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sun, 09 Jan 2022 11:42:22 +0000
Message-ID: <140774.c1008281651@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008281651
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fairly certain we should add a flag to `cabal` to _not_ generate Path's modules if not explicitly requested. It's an absolute misfeature, and one of the few places that completely break relocatability.

I’ve been wanting to patch cabal so that it only generates the `version` symbol in `Paths` by default, and then have overrides in nixpkgs that we can selectively enable for packages that also need to access the symbols which expose paths like `libdir`. The we won’t run into these accidentally in the future.

Maybe somebody else wants to do that?
