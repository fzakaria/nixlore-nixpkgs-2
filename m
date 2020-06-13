From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: buildPythonPackage: perform tests in separate derivation
Date: Sat, 13 Jun 2020 22:42:41 +0000
Message-ID: <90240.c643687240@nixpkgs.nixlore.dev>
In-Reply-To: <90240@nixpkgs.nixlore.dev>
References: <90240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90240#issuecomment-643687240
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having some tests I think is really beneficial for checking for regressions, and it pairs will with `nixpkgs-review` which essentially means that if it builds, it's working. 

I think having separate derivations for tests might be really useful for something like pytorch, in which the test suite is very resource and time intensive. But, only ofborg is realistically going to run it, maybe if `nixpkgs-review` supports running the `tests` passthru will it be more useful. But I think the usefulness of this is limited by how much this will be enforced.

Another idea is to have two checkPhases, one that gets ran with the build, and an optional longer test which gets added to `passthru.tests`. Something like `checkPhase` and `longCheckPhase` ... or something to that effect.

I might also be missing what a separate test derivation is trying to solve.
