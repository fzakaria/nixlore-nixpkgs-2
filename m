From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Fri, 11 Mar 2022 01:36:53 +0000
Message-ID: <163443.c1064685105@nixpkgs.nixlore.dev>
In-Reply-To: <163443@nixpkgs.nixlore.dev>
References: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443#issuecomment-1064685105
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to remove `isDerivation` from the `check` as it's a special case of `isStorePath`, but this causes errors when evaluating the manual because of the `scrubDerivations` logic that replaces derivations' `outPath` with a placeholder that's not a store path. This is unfortunate, and I wonder if we should replace the placeholder with something like `"/nix/store/<hash>-${drv.name}"` which passes `isStorePath`. Or if we even really need to scrub, as this seems to be a hacky workaround for options that don't use `literalExpression` properly.

EDIT: the next error after that is for `system.build.toplevel`, which evaluates to a placeholder like `/0q4mdnmqvglk0yj4d9dmgk4gq5kyjz2p7b7389yj88y42kr1g6cm` (probably because it's the thing we're currently building, is this because I'm using `ca-derivations`?)

Anyway, this is probably not for this PR.
