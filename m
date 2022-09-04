From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] eask: init at 0.6.43
Date: Sun, 04 Sep 2022 10:25:26 +0000
Message-ID: <178053.c1236306261@nixpkgs.nixlore.dev>
In-Reply-To: <178053@nixpkgs.nixlore.dev>
References: <178053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178053#issuecomment-1236306261
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have planned to use deno in the future (not sure if this affect the decision making)

Not sure how packaging Deno is different from Node, but if you switch you should update the package anyway. So this is not reason enough to not use our monolith Node.

> So we simply add it to [pkgs/development/node-packages/node-packages.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.json). Some reference PRs I found:

You also need to run the script to generate a new lock file and test your changes.

> Should I still add myself as a maintainer?

I don't think we have maintainers for Node packages. You can still add yourself to the maintainer list if you want, but I think it would be strange to have a maintainer in the list not being referenced anywhere.

> I have tried rebase the previous commits into 1. Does that work? It might be easier for me to create another PR? sweat_smile

The commits still looks wrong, now I see 8 separate commits.

Our workflow here in nixpkgs is heavily rebase centric (for PRs, we do merges in `master` branch), so if you plan to contribute in the future this is a good opportunity to learn how to do rebase properly.

But yeah, you can create another PR since you're probably going to change everything. Just keep in mind that you can't run from rebasing forever.
