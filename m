From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node packages include peer dependencies
Date: Tue, 02 Jun 2020 05:20:08 +0000
Message-ID: <89269.c637282466@nixpkgs.nixlore.dev>
In-Reply-To: <89269@nixpkgs.nixlore.dev>
References: <89269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89269#issuecomment-637282466
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, the thing is packages would need to have their peerDependencies to work, but to do it the nix way we would want those packages to be installed as their own derivations and then linked in. But in that case we would have to do something like this:
https://github.com/terlar/nixpkgs/commit/040444a1c1b3e6830e64b8eb081825a2a93b11f7
For every such package, would we prefer that instead? That was my first idea.

The drawback of doing like this is only that the package is bundled together with the package and therefore duplicated across the store in every place where that peer dependency is used. But is that really so bad?
