From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.modeled: fix build
Date: Tue, 29 Nov 2022 18:16:49 +0000
Message-ID: <203260.c1331098165@nixpkgs.nixlore.dev>
In-Reply-To: <203260@nixpkgs.nixlore.dev>
References: <203260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203260#issuecomment-1331098165
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying the suggestion, I could not get to build. I was too happy to pass `nixpkgs-review wip` (no packages were built) and create this PR. I was investigating a little further

after disabling tests, it _builds_. However, `zetup` is required at runtime and its version check occurs when module `medeled` is imported. The check needs `__version__` variable in `__init__.py` of path package which fails.
