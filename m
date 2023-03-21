From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Tue, 21 Mar 2023 17:53:33 +0000
Message-ID: <221361.c1478345751@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1478345751
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Checking `/` makes it more lawful.

Interesting, I haven't considered that. At least for manual filter writing this is more cumbersome, since e.g. just `path: type: path == ./src` wouldn't work anymore, because `/` would be filtered out. But it does seem more lawful, I'll consider this if we actually need to e.g. mirror the Nix behavior in Nixpkgs.


> > * Moving the `.nix` file around that does the source filtering requires updating all the absolute path expressions within it. Subpath strings wouldn't have to be updated.
> 
> Conversely, if you change the root of the source, perhaps because you need to include something from a parent directory, you have to update the subpath strings.

Good point, I'd say these two use-cases are needed about equally often too.

> > * You practically can't use path values for filtering non-local repository sources, e.g. something from NIX_PATH, or if we wanted the same interface to filter fetched sources.
> 
> This is unnecessary IFD anyway. Good riddance.

I wasn't thinking of IFD, but instead of a `pkgs.filterSource` that works based on derivations, which _could_ be implemented with an interface like `pkgs.filterSource { src = pkgs.fetchFromGitHub { ... }; include = [ "src" "Makefile" ]; }`. But that's just a potential future thing, not very relevant.

> > 3. It's easy to accidentally import paths into the store _while_ you're trying to filter them out, e.g. `path: type: hasSuffix ".nix" path` would import `path` into the store!
> 
> `hasSuffix` shouldn't do that.

At least https://github.com/NixOS/nixpkgs/pull/221204 doesn't prevent that case yet, but yes it probably shouldn't do that.

I'll think about the interface more with the points you made.
