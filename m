From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update transitive-broken.yaml
Date: Thu, 20 Apr 2023 10:33:07 +0000
Message-ID: <226897.c1516097414@nixpkgs.nixlore.dev>
In-Reply-To: <226897@nixpkgs.nixlore.dev>
References: <226897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226897#issuecomment-1516097414
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thielema It‘s actually great that you are wishing to fix packages you care for. And we will gladly support you with that. Would be cool if we can fix them until branch-off. We never know which packages users care about so getting that feedback is valuable.

To give you a bit more actionable feedback: From a look at the transative-broken.yaml, we can’t tell why these packages are broken, concretely which of their dependencies is. To figure that out you need try to build them and look at the evaluation error which will tell you about some broken package. Then you will need to fix that package.  Step one would be to remove the packages from the broken.yaml and then run maintainers/scripts/haskell/regenerate-hackage-packages.sh, then you try to ubild again and see what the problem is. Sadly we currently don’t have great docs about how to do that, but https://nixos.org/manual/nixpkgs/unstable/#haskell-overriding-haskell-packages might be helpful.
