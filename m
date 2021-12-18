From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: support JIT
Date: Sat, 18 Dec 2021 09:37:03 +0000
Message-ID: <150801.c997176754@nixpkgs.nixlore.dev>
In-Reply-To: <150801@nixpkgs.nixlore.dev>
References: <150801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150801#issuecomment-997176754
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally noticed that [Python](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/default.nix#L22) uses the same way of getting a self reference as [PostgreSQL here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/default.nix#L15): instead of `let this = stdenv.mkDerivation {...}; in this` it receives a `this` argument, which is passed from the surrounding code. Because of that `this` is not actually a reference to the same package, but to the package that is defined in an attrset somewhere. _Usually_ it's the same, but that is not so when arguments are locally overridden, or perhaps for weird overlays (both points don't apply to Python as much).

I can't grasp any merits of this implementation; `let` leads to no clunky `postgresql = ... { self = postgresql; }` boilerplate, and current scheme leads to unexpected results when evaluating, say, `(postgresql.override { jitSupport = true; }).pkgs.postgis`. However I feel it must be something there that I don't see -- what is it?
