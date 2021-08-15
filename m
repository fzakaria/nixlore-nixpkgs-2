From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Sun, 15 Aug 2021 08:05:52 +0000
Message-ID: <134124.c899012992@nixpkgs.nixlore.dev>
In-Reply-To: <134124@nixpkgs.nixlore.dev>
References: <134124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134124#issuecomment-899012992
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a better way to keep this fix in place for the future?

It might be a better idea to send this PR to the `haskell-updates` branch, and then back-port this PR after it is merged in there.

Each nixos release is branched-off from the `master` branch here in nixpkgs.  https://github.com/NixOS/nixpkgs/pull/111985 was sent to `release-20.09`, so it never ended up in `master`.  Sorry for not let telling you about this at the time.

If you send a PR to `haskell-updates`, then it should get merged into `master`.

I think there is some sort of action that lets us automatically create a backport, so hopefully it is not too much additional work for you.

> As you can seen in the previous PR, we tried to reach the maintainers of this package but we didn't succeed.

One thing I was wondering, is there a repo for this readline package on github?  If so, can you create an issue or send a PR there and link to it from a comment in the code?  If you are able to send a PR, then you should also just be able to `fetchpatch` from that PR, which would mean that we wouldn't need to carry this patch around in nixpkgs.

If there is no upstream repo, the we'll probably have to carry around this patch in nixpkgs.
