From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netdata, since v1.41.0, includes a new, non-free version of the dashboard
Date: Sun, 24 Sep 2023 21:52:59 +0000
Message-ID: <256964.c1732678009@nixpkgs.nixlore.dev>
In-Reply-To: <256964@nixpkgs.nixlore.dev>
References: <256964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256964#issuecomment-1732678009
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making Netdata exclude the v2 dashboard is simple (and the fallback to v1 Just works™). The PR [1[ does just that, and I also file a PR to upstream to see how they think [2].

On the other hand, making v1 dashboard build by itself is more complex than I thought. The NPM dependencies in @netdata/dashboard is _ancient_. It's so old that it won't build with NodeJS 18 and node2nix's dependency resolution. I get it to build with NodeJS 14, but that's marked insecure now. Even with dashboard already in the store, the NodeJS 14's insecure flag is still being evaluated as netdata's transitive dependency.

So I give up on that front for now. The branch containing the work is at [3]. I'll open another issue for getting the v1 built by itself, but for now, the v2 dashboard is now excluded.

[1] https://github.com/NixOS/nixpkgs/pull/257143
[2] https://github.com/netdata/netdata/pull/16040
[3] https://github.com/peat-psuwit/nixpkgs/tree/netdata-self-built-dashboard
