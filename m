From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Fri, 12 Jun 2020 15:12:21 +0000
Message-ID: <90143.c643326653@nixpkgs.nixlore.dev>
In-Reply-To: <90143@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#issuecomment-643326653
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexarice In general, all packages that are marked broken will have `hydraPlatforms = []`.  Packages that are not marked broken will have `hydraPlatforms` not specified (unless they can only be built on darwin or linux or something).

As far as I know, a package that is _not_ marked broken, but does have `hydraPlatforms = []`, should not be built by Hydra.

I'm not surprised that `Agda` has `hydraPlatforms = []`, since its license is "unknown", but I _am_ surprised that it is being built by Hydra.

I was wondering if @peti would have some idea why this is happening.
