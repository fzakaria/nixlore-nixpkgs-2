From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Wed, 13 Oct 2021 03:59:02 +0000
Message-ID: <141229.c941895178@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-941895178
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there are three tiers of packages: 
1. Core packages: we shouldn't merge into master if these are not building
2. Easy fix packages: packages that just require a few lines in `default.nix`, we should be aiming to fix these before merging into master, but in a pinch they can be marked broken, unlike core packages.
3. Hard fix packages: R_cache, and packages depending on it, needed a bit of thought and investigation to get them working. These packages can be marked as broken, and fixed later.

Deciding what counts as a core package is another question. Certainly, packages we use from Nix to maintain R are candidates. Hub Packages could be too. We could look at CRAN downloads to find popular packages, and support the top X. 

I'm not sure exactly what we are trying to achieve with "core" packages though. The average R user should have all their packages working? We can update the package set with the current state in master? Personally, I would just fix any packages I use, and any packages that people asked for in a PR or issue, but just once. That will cover the most popular packages without fixing everything.
