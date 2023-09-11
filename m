From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.nixpkgs-check-by-name: Fix for symlinked tempdirs
Date: Mon, 11 Sep 2023 23:11:14 +0000
Message-ID: <254435.c1714709127@nixpkgs.nixlore.dev>
In-Reply-To: <254435@nixpkgs.nixlore.dev>
References: <254435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254435#issuecomment-1714709127
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, this looks a bit like [NixOS/nix#2706](https://github.com/NixOS/nix/issues/2706), though I don't fully understand it yet.

Indeed this was it. Apparently cargo runs tests in parallel by default, which triggers this, combined with the fact that the Nix store in the `nix-build` was not initialised beforehand.

One way to fix this would be to make cargo run tests sequentially, which could be done with `dontUseCargoParallelTests = true;`, but that's a bit hacky.

Instead I'm going to copy the fix for this from https://github.com/tweag/lorri/pull/58: Initialising the store beforehand.

Btw I'm not sure why this wasn't a problem before when we already had two separate tests, we have three now, oh well :shrug:

This should be good now!

Note to self: Use `tests.nixpkgs-check-by-name` in the commit message, that way ofborg should build it by default.
