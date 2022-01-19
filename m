From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Wed, 19 Jan 2022 16:11:52 +0000
Message-ID: <152626.c1016624922@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1016624922
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From looking through other usages in `nixpkgs` for `buildGoModule`, some differences to `cockroachdb` seem to be:

* Typically there is no custom `buildPhase`. Maybe this is what messes up `GOPATH`?
* Nearly everyone uses `fetchFromGithHub`, so this is the standard way to go.

So maybe try with `fetchFromGitHub` + no custom `buildPhase`?

Or at least compare the custom `buildPhase` to `pkgs/development/go-modules/generic/default.nix`. In there, we have `export GOPATH="$TMPDIR/go"` in the `configurePhase`, so maybe this is in contradiction to some assumptions in the custom `buildPhase`?
