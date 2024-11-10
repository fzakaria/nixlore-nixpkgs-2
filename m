From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Sun, 10 Nov 2024 10:16:08 +0000
Message-ID: <254369.c2466673535@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2466673535
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See my comment https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2080460150 for how to build a yarn berry application. It splits the build into two stages/derivations:

1. Fetch the yarn deps with a Nix fixed-output derivation. This allows using the network and the result is verified using a hash for reproducibility.
2. In a regular Nix offline build, configure Yarn to point at the deps and run a build

There's a big problem with this a approach though. If Yarn ever gets updated and ever so slightly changes how it generates the dependencies, then the fixed-output derivation suddenly becomes non-reproducible and fails the hash check. This may go unnoticed for a while because it's binary cached... until it's not.

The way this is handled in `pnpm.fetchDeps` #290715 is that it explicitly requires you to pick the version of pnpm to fetch the deps with (e.g. `pnpm_8`, `pnpm_9`). I would suggest taking the same approach when formalizing a solution for yarn berry.
