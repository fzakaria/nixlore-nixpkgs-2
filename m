From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Mon, 14 Aug 2023 07:31:39 +0000
Message-ID: <231118.c1676819606@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-1676819606
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium I've figured out why pomegranate behaves the way it does. Turns out the problematic part is [line 957](https://github.com/jmschrei/pomegranate/blob/b8a0c386eb6a499185c2a3d71df6e470948be415/pomegranate/bayesian_network.py#L957) in the pomegranate source code. Looks like `nx.shortest_path` is not deterministic. According to [this SO answer](https://stackoverflow.com/questions/48036690/the-unambiguity-of-choosing-the-shortest-path-in-networkx), you aren't guaranteed to get the same shortest path every time you run `shortest_path` because the shortest paths are stored as dicts and not lists by networkx internally. The function gives you *a* shortest path, which depends on how the paths have been discovered and stored.

Furthermore, because I was curious, I got all shortest paths from the test suite input and sorted them to find that both Fedora and Nixos give the same shortest paths. There are a large number of shortest paths so I couldn't compare them. It's not that the code is working weirdly on nixos, it is that the storage of the paths is different so the random path which surfaces on nixos seems to be different from the one which surfaces on Fedora.

There's three ways in which this could be dealt with. One, we can simply patch that test out because it's failing due to a very random quirk which seems to be within the bounds of expected behaviour. Two, we could patch that test with the values we get and then run it anyway. Three, we report this to the upstream author and see what his response is.

What do you suggest?

Edit: tuns out there's also a networkx version discrepancy. We're on 3.0, upstream are using 3.1.

Edit 2: Never mind, it seems to make no difference.
