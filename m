From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dinoscore: init at 0.4.0
Date: Tue, 28 Mar 2023 13:40:09 +0000
Message-ID: <223416.r1361113849@nixpkgs.nixlore.dev>
In-Reply-To: <223416@nixpkgs.nixlore.dev>
References: <223416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223416#pullrequestreview-1361113849
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using `pkgs/unit` from [RFC 140](https://github.com/NixOS/rfcs/pull/140) is not okay! For one, the RFC isn't accepted yet, meaning it might still change considerably or not even get accepted at all. And for another, a lot of thought went into trying to establish `pkgs/unit` as a cleaner foundation, with CI checks to ensure units don't access files outside their unit, autocalling to remove the burden to edit `all-packages.nix`, the limitation that you can't use them for non-packages for now, the establishment of `package.nix` files, lowecasing of shards to avoid problems on Darwin, etc. These things have a point, they're not just extras.

And I find it rather disrespectful for you to just go ahead and open this PR without even pinging anybody from the RFC. The first PR to introduce a new convention sets a precedent, meaning that if this were merged, we can expect a lot of others to follow, which in turn causes a series of problems. And once people are used to something, that thing becomes the convention, even if it has functional problems.

In fact this is also exactly why we're in such a deep mess with Flakes right now, because Eelco just ended up pushing Flakes as experimental when [the RFC](https://github.com/NixOS/rfcs/pull/49) struggled. People started using it despite being experimental, and now we're having a really hard time changing it. We cannot let that happen here.

If you like the idea of the RFC, then the best way to make it go faster is to help out with it, we're still looking for a shepherd after all, and until we find one we can't proceed with it.
