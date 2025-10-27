From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages not deterministic
Date: Mon, 27 Oct 2025 15:35:22 +0000
Message-ID: <151347.c3451940090@nixpkgs.nixlore.dev>
In-Reply-To: <151347@nixpkgs.nixlore.dev>
References: <151347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151347#issuecomment-3451940090
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some testing, and while the `-fobject-determinism` is known not to be perfect, it does help significantly.

There is a measurable performance hit: for `haskell.packages.ghc912.these` it was in the order of 'tens of milliseconds' on an ~11-second build. For a more substantial package (`haskell.packages.ghc912.hoogle`), that was about 2 seconds slower for a 46-second build (averages across 4 builds each).

I think we should seriously consider adding `-fobject-determinism` by default for 9.12, to start flagging any problems even while we're still on 9.10 by default right now.
