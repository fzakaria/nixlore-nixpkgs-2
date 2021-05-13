From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hnix: unbreak
Date: Thu, 13 May 2021 13:45:29 +0000
Message-ID: <122706.c840571603@nixpkgs.nixlore.dev>
In-Reply-To: <122706@nixpkgs.nixlore.dev>
References: <122706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122706#issuecomment-840571603
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not users using the hnix binary.

But users who try to build a project that relies on two different libraries, where both use different semialign versions with nix.

In general overrides are not an issue for leaf packages but tend to be problematic for packages which get used as libraries.

After thinking about this I realize that the issue is not as big as I thought. a) when you develop on a project with cabal and install hnix and e.g. relude (with the different version) via your nix-shell cabal will still succeed in finding a working buildplin and b) even better, I think if you build a package with nix that takes relude and hnix as direct dependencies it will, I think, just build the package with the relude passed in via hnix and ignore the different relude passed in directly. It will only be a problem if you really try to combine two packages which have already been compiled with different relude or semialign versions.
