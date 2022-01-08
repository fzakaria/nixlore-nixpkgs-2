From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sat, 08 Jan 2022 09:06:51 +0000
Message-ID: <140774.c1007919832@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1007919832
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly certain we should add a flag to `cabal` to *not* generate Path's modules if not explicitly requested. It's an absolute misfeature, and one of the few places that completely break relocatability.

We'd likely want to either outright disable:

https://github.com/haskell/cabal/blob/c66a1260f86c9c2f16dc319604f766fd8f756045/Cabal/src/Distribution/Simple/Build.hs#L758-L782

or put it behind some flag `--with-paths-module`.
