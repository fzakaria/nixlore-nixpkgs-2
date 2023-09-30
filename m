From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jax requires jaxlib at runtime
Date: Sat, 30 Sep 2023 00:17:25 +0000
Message-ID: <258089.c1741598987@nixpkgs.nixlore.dev>
In-Reply-To: <258089@nixpkgs.nixlore.dev>
References: <258089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258089#issuecomment-1741598987
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fatal Python error: Segmentation fault

I've also seen these segfaults, and I find them to be concerning... If you (or any internet friends) have any ideas, I'd love to debug somehow. Seems like it only happens on certain CPUs.

> Additionally, peak memory usage during tests with -j3 was ~15 GB for me, so I suggest we give pytest-xdist another chance, because that reduced test time down to 17 minutes.

Ah yeah, this is a tough one. Enabling parallelism broke builds for me on nixpkgs-upkeep, hence the removal of pytest-xdist. I'm open to re-enabling pytest-xdist, so long as it doesn't break nixpkgs-upkeep builds.

> peak memory usage during tests with -j3 was ~15 GB for me, so I suggest we give pytest-xdist another chance

Not sure I follow... shouldn't increasing parallelism increase memory pressure? EDIT: upon re-reading, I see that you mean that 15GB should be small enough. Sadly, the GH Actions free runners only support 7G RAM ([docs](https://docs.github.com/en/actions/using-github-hosted-runners/about-github-hosted-runners/about-github-hosted-runners#supported-runners-and-hardware-resources)).
