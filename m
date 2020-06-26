From: "pepeiborra" <pepeiborra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: doHaddockInterfaces
Date: Fri, 26 Jun 2020 08:03:42 +0000
Message-ID: <91557.c650043026@nixpkgs.nixlore.dev>
In-Reply-To: <91557@nixpkgs.nixlore.dev>
References: <91557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91557#issuecomment-650043026
X-GitHub-Login: pepeiborra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pepeiborra Would you be able to explain a little bit more about what this does, and why we would want to enable it? (And possibly link to upstream documentation? Although it sounds like it might not be documented upstream...)
> 
> In my experience, many packages have incorrect haddocks, so I'd be somewhat hesitant to enable this by default if it causes compile errors.

The `-haddock` flag instructs GHC to parse doc comments with Haddock, and embed the results inside `.hi` files, which are compilation artifacts and get distributed together with libraries. This makes Haddocks available to `ghci` and other tools like ghcide/hls, which is the main motivation to enable it.

Your concern is fair, some packages have incorrect haddocks (specially in test suites) and `-haddock` will break the build. But I believe this PR should not introduce a problem, because:

- The default value for `doHaddockInterfaces` is `doHaddock && !doCheck` which equals `False` as the default value for `doCheck` is `true`
- There are lib functions to change `doHaddockInterfaces` on a per library basis.
