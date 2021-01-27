From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Wed, 27 Jan 2021 20:50:22 +0000
Message-ID: <110813.c768568376@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-768568376
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 yes I know.

This is weird situation. I think this problem is not caused by infinite recursion, but most likely by recursing too deeply. Maybe this condition is triggered when we evaluate all derivations on a cold cache, but not an individual package or a sub set.

What I think might contribute to this problem is the store derivations of NPM package deployments -- basically all dependencies including transitive dependencies in the entire closure become a direct dependency of the package to be deployed. Sadly, I see more and more NPM projects that use a substantial amount of dependencies (mostly micro-packages with only single functions).

For example, I see many packages in the closure of `zigbee` that are very small, such as the `isarray` package, which people probably should not use.

The only way to break out of this cycle, is probably a partial upgrade in which some packages are deployed with node2nix 1.9.0 and some still with 1.8.0. A binary cache probably contributes to the fact that not everything needs to be evaluated.

The real solution, of course, would be to change `node2nix` to not generate such large store derivations. It is already on my drawing board. This is obviously something that requires quite a bit of rework that will cost some time.
