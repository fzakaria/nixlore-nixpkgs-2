From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.47.0 -> 1.48.0
Date: Fri, 05 Aug 2022 22:18:05 +0000
Message-ID: <182157.c1207019560@nixpkgs.nixlore.dev>
In-Reply-To: <182157@nixpkgs.nixlore.dev>
References: <182157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182157#issuecomment-1207019560
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because of single downstream failures

`arrow-cpp` has around 500 reverse dependencies of its own, so a "single failure" isn't really a single failure.

> But it is not your responsibility to fix all (last percent(s)) downstream packages. Otherwise no one could or would want to maintain core packages because it also draws in partly maintenance of 100 or sometimes 1000 downstream packages.

Core packages with this number of rebuilds should be merged to staging, not master. The lack of complete testing is compensated for by the opportunity to make fixes before breakage affects development of the >90% of PRs that target master.

(packages with ~500 rebuilds live in an uncomfortable hinterland of course)
