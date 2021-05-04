From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 04 May 2021 05:38:04 +0000
Message-ID: <121555.c831694346@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-831694346
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I relied so heavily on the buildMix helper is that it let me define a set of packages that follow a pattern familiar to most other nix packages, then list the dependencies with beamDeps. I was working off of the stable Nixpkgs documentation, so I wasn't aware it was being removed.

An example of a (very simple) phoenix project that uses this is at https://git.imnotsoup.com/inkhorn. You can see from the default.nix file that it uses the buildMix helper, except it overrides the installPhase and adds a postBuild step to create a release.

Personally, I find buildMix to be an intuitive and useful way of describing mix builds. But I will take some time to catch up on the discussions around why it is being removed. I will also try to get familiar with MixRelease and fetchMixDeps.
