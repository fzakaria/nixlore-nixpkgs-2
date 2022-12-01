From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level.nix: add forbiddenDependenciesRegex option
Date: Thu, 01 Dec 2022 18:21:14 +0000
Message-ID: <203956.c1334171363@nixpkgs.nixlore.dev>
In-Reply-To: <203956@nixpkgs.nixlore.dev>
References: <203956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203956#issuecomment-1334171363
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add tests.
We'll need at least two test cases.
1. A failure to build `toplevel`. I've added [`testBuildFailure`](https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailure) for the kind of test. You may add the test to `nixos/tests/all-tests.nix`. The wiring isn't great yet, but kind of works. See `etc =` in that file. (Seems to have a currentSystem impurity, fwiw)
3. A successful build of a NixOS configuration with forbidden `-dev`.

> LGTM, will let @roberth weigh on the in-depth consequences.

Not foreseeing any complications.

Regardless it's low risk, because the check can be removed.
