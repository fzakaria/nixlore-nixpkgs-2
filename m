From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS responses are cached
Date: Thu, 13 Oct 2022 20:14:28 +0000
Message-ID: <135888.c1278129060@nixpkgs.nixlore.dev>
In-Reply-To: <135888@nixpkgs.nixlore.dev>
References: <135888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135888#issuecomment-1278129060
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and @NinjaTrappeur took a closer look at the nscd protocol and codebase. It's not really possible to run it in a pure "no caching mode.

However, we found a good replacement: [nsncd](https://github.com/twosigma/nsncd).
It's written in rust and was only missing host related lookups to be usable for NixOS, or other distros running nix-built binaries, so we sent PRs to add this upstream, they are awaiting review.

Try the following snippet to switch your system(s) to a version containing all the PRs:

https://gist.github.com/flokli/b1b0a1d2c0b7ba6e73101e1447812114

I hope this gets included soon upstream.

On top of https://github.com/NixOS/nixpkgs/pull/194916, I also added an integration test for nsncd to `nixosTests.nscd`, see [my nixpkgs nsncd branch](https://github.com/flokli/nixpkgs/tree/nsncd) for details. It validates dynamic user lookup, host lookups via glibc-internal nss modules and external nss modules work, like they do with nscd.

It would be nice if more people could test this!
