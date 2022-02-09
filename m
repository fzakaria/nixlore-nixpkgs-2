From: "AMDmi3" <AMDmi3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix packages.json.br for tarball
Date: Wed, 09 Feb 2022 15:22:51 +0000
Message-ID: <158548.c1033877175@nixpkgs.nixlore.dev>
In-Reply-To: <158548@nixpkgs.nixlore.dev>
References: <158548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158548#issuecomment-1033877175
X-GitHub-Login: AMDmi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I don't get why missing position is an error really.

Repology requires a pointer to package sources, so one could at least trace where a version comes from and see how something is packaged.
Before, only a few packages lacked `position` so these were considered bogus and skipped. Now some bulk categories of packages (`perl*Packages.*`, for instance) lack `position`. This is in fact not a bad thing, as their `position`s were useless anyway, being the same for all packages (as in `lib/attrsets.nix:369` for perl packages), and not pointing to individual recipes. I've even had to explicitly ban `pkgs/development/r-modules/generic-builder.nix:53` as it produced 22k useless links.

Now I should probably remove the limitation and allow packages without `position`. Still, I'd like some more consistency here:
- Can `position` which does not point to an individual package be removed in all cases? Such as the mentioned R packages.
- Or, instead, can `position` be made to point to something meaninful for these cases?
- What causes it to be missing for some individual packages? Such as `xonotic`, which has its own recipe.
