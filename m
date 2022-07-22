From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: All pods crashing with latest version
Date: Fri, 22 Jul 2022 09:18:43 +0000
Message-ID: <181790.c1192364284@nixpkgs.nixlore.dev>
In-Reply-To: <181790@nixpkgs.nixlore.dev>
References: <181790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181790#issuecomment-1192364284
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> poll base components status

That ends up being a bit of a challenge, since running base components naively requires networking to download all those images.

The existing test right now just skips all those components for that reason:

https://github.com/NixOS/nixpkgs/blob/97315301e0c39183f4474cdf940b31e53b9de3df/nixos/tests/k3s-single-node.nix#L52

There is a potential solution there though: k3s upstream has an "airgapped images" tarball, and I think we could fetch that into the nix store, which we can then access in the test VM and then `ctr image import` all the images.

Anyway, I did get a multi-node test written (over here https://github.com/NixOS/nixpkgs/pull/182445), but I don't have much confidence it actually would have definitely caught this issue, though it should get flannel issues, and anything that would crashloop earlier / quicker.
