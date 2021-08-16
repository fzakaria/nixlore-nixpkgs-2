From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Mon, 16 Aug 2021 08:45:27 +0000
Message-ID: <134295.c899334525@nixpkgs.nixlore.dev>
In-Reply-To: <134295@nixpkgs.nixlore.dev>
References: <134295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134295#issuecomment-899334525
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did send a email to libraries@haskell.com in [another PR](https://github.com/NixOS/nixpkgs/pull/111985/) I made for `release-20.09`. I got an error response saying that I was not authorized to post to that mail list :-/

As for calling to `configure` from nix, I honestly don't remember if I tried that, it was long ago when I wrote this patch. I sort of remember that trying to bypass `Distribution.Simple` by manually running autoconf tools didn't get me to a compilable state. After some investigation of the history of `Distribution.Simple` I found that they once suggested to move to `autoconfUserHooks` when migrating to Cabal 3, so I just did that: https://hackage.haskell.org/package/Cabal-2.4.1.0/docs/Distribution-Simple.html#g:3
