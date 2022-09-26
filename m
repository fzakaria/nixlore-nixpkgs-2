From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Mon, 26 Sep 2022 13:28:17 +0000
Message-ID: <192273.c1258043618@nixpkgs.nixlore.dev>
In-Reply-To: <192273@nixpkgs.nixlore.dev>
References: <192273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192273#issuecomment-1258043618
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fails due to version upper bounds

That's expected, as said the overlay is pretty much stale.



> I never really understood why cabal allows upper bounds on dependency versions.

Version numbers allow infering when any API breaking change may be done via [PVP](https://pvp.haskell.org/). In general it is wise (under the assumption that we are constraint-solving) to be more conservative, so that we avoid the situation of a valid install plan that fails to build. Hackage revisions allow updating the upper bounds without creating a new release altogether which in theory should make this system fairly sensible, but in practice maintainers are not that diligent.

Since we are not constraint solving, but curating a package set, we have a lot more issues with this approach than the average cabal-install user.
