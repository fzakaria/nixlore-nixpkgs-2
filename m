From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell updates maintainer
Date: Fri, 21 Apr 2023 17:25:51 +0000
Message-ID: <227427.c1518132230@nixpkgs.nixlore.dev>
In-Reply-To: <227427@nixpkgs.nixlore.dev>
References: <227427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227427#issuecomment-1518132230
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that’s a lot of packages.^^ But I see you maintain all of them on hackage, so we are very happy for you to take ownership for them here, too. Cool.

A couple of points:

1. A while back, I wrote down this information about fixing packages and being a maintainer. https://md.darmstadt.ccc.de/haskell-packages-contribution-checklist#What-does-it-mean-to-be-a-maintainer-of-a-Haskell-package Maybe have a look at that.
2. If a package you maintain is broken by a dependency of it, you will get notified either way, even if you are not a maintainer of a broken dependency. You might consider only becoming a maintainer of some of the packages. But in your case, that doesn’t seem to make a lot of sense.
3. To conform more to the contributor's guide, your commit message should start with a scope. e.g. `haskellPackages: …`
4. You need an entry in `maintainers/maintainer-list.nix`.
5. We, or rather our tooling, only notifies maintainers when packages break. So if you want to confirm that they all work, you will need to check that manually. One idea in this case, with which I would be okay, would be to simply throw them all out of the broken.yaml, merge, let hydra create the report and see how much breakage is happening.
