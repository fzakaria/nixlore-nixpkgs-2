From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jax requires jaxlib at runtime
Date: Sat, 30 Sep 2023 00:22:17 +0000
Message-ID: <258089.c1741600842@nixpkgs.nixlore.dev>
In-Reply-To: <258089@nixpkgs.nixlore.dev>
References: <258089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258089#issuecomment-1741600842
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also seen these segfaults, and I find them to be concerning... If you (or any internet friends) have any ideas, I'd love to debug somehow. Seems like it only happens on certain CPUs.

I lack experience debugging crashes, and I would hope that the stack traces in the build logs are sufficient to go upstream. Especially because we see this on multiple machines. But I kinda expect Google not to care for our issues anyway.

> Ah yeah, this is a tough one. Enabling parallelism broke builds for me on nixpkgs-upkeep, hence the removal of pytest-xdist. I'm open to re-enabling pytest-xdist, so long as it doesn't break nixpkgs-upkeep builds.

I'm unaware of the specs of your nixpkgs-upkeep builders, but the ideal outcome would be to have it cached on cache.nixos.org.

> Not sure I follow... shouldn't increasing parallelism increase memory pressure?

Yes, I'm just saying this was peak memory usage while the test suite was running on my Ryzen 5600.
