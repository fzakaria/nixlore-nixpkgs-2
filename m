From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Mon, 26 Jul 2021 19:34:44 +0000
Message-ID: <131271.c886971326@nixpkgs.nixlore.dev>
In-Reply-To: <131271@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#issuecomment-886971326
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is finally green. While fixing the eval failures I found a couple of potential bugs that showed themselves via this change, one of which is the above for `krunner`.

As somewhat expected, this increases eval time by a bit, @GrahamcOfBorg shows



stat | before | after | Δ | Δ%
-- | -- | -- | -- | --
cpuTime | 323.85 | 328.14 | 4.29 | 1.33%

We'd have to do more evaluations to get a good statistical estimate of it though.

This is really the only problem with this PR imo. Could be fixed by:
- For now making sure that CI runs with the `callPackageWith` changes, but not normal evaluation.
- In the long term, implement `callPackageWith` as a Nix builtin
