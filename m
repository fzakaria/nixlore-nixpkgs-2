From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Sun, 24 Apr 2022 18:43:26 +0000
Message-ID: <168650.c1107895774@nixpkgs.nixlore.dev>
In-Reply-To: <168650@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1107895774
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I wrote

> one day we wake up and realize that we can't rebuild the bootstrap-files tarballs without breaking stuff.

I should have said "without breaking the stdenv bootstrap process" instead of "stuff".

> We had `.test` in these `stdenvBootstrapTools`, running on Hydra: https://hydra.nixos.org/eval/1757655?filter=stdenvboot (maybe I missed your point)

It looks like `test-bootstrap-tools` rebuilds the bootstrap tools, unpacks them, and uses them to (a) run gcc on a one-liner "hello world", and (b) check that `foo --version` doesn't crash for foo in {sed, find, diff, patch, make, awk, grep, gcc}.  That's good, it'll let us know if the bootstrap-files become totally broken at some point.

I'm proposing to go further, by replacing or augmenting (a) and (b) with "**rebuild all of stdenv**".  If this puts too much burden on Hydra it could run weekly or less often.

After spending the last two weeks digging around in the stdenv-bootstrap process I'm a little bit worried about the stdenv-bootstrap process making subtle undocumented assumptions about the bootstrap-files.  We might not be able to document all these assumptions, but we can at least use automated testing to alert ourselves immediately at whatever commit they end up being violated.
