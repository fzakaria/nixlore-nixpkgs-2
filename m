From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{hedgehog-classes, hgeometry, hgeometry-combinatorial}: unbreak
Date: Mon, 22 Mar 2021 00:21:56 +0000
Message-ID: <116931.c803689140@nixpkgs.nixlore.dev>
In-Reply-To: <116931@nixpkgs.nixlore.dev>
References: <116931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116931#issuecomment-803689140
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann In my experience, plain `doctest` is pretty unreliable, which is why most libraries have switched to using `cabal-doctest`.

However, I don't know what could be causing the error you're seeing in noinia/hgeometry#132.

My only guess is that https://github.com/noinia/hgeometry/blob/1aa137819b8b959f842adf7cd7172bbf5ec20adf/hgeometry-combinatorial/doctests.hs doesn't specify anything about `c-sources`, while the `.cabal` file does: https://github.com/noinia/hgeometry/blob/1aa137819b8b959f842adf7cd7172bbf5ec20adf/hgeometry-combinatorial/hgeometry-combinatorial.cabal#L198-L199.  I imagine that GHC (well, `doctest`) doesn't have any way of figuring this out for itself, while `cabal` does.
