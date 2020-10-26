From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Mon, 26 Oct 2020 21:09:06 +0000
Message-ID: <101369.c716824913@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-716824913
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Besides perhaps running some NixOS tests, I don't see anymore blockers - All possible mixed versions of Qt should be eliminated. There are not much  :heavy_check_mark: marked on the changed packages since d0609043c32 has removed the problematic inheritance I expect most of the breakage came from.

Definitely there could be more packages broken, but they should be broken only if:

1. They link to a dependency that's defined in the widest scope of `all-packages.nix` using a certain `libsForQt5*` and not in all of `libsForQt5*` scopes, i.e not here:

https://github.com/NixOS/nixpkgs/blob/630f19b3ef9cebef1b85bc5c8c6e1fe2a3c6aa01/pkgs/top-level/all-packages.nix#L15102-L15104

2. Either of:
   - They are called using a different `libsForQt5` then the dependency.
   - The dependency imports `qt5` directly, which will then default to 515, while the package might be defined also in the widest scope, using e.g `libsForQt514`.

----
