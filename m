From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 22:30:45 +0000
Message-ID: <247490.c1668658057@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1668658057
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am OK with the general direction of the compromise, but there is something that needs to be cleared up:

1. I called that file `examples.nix` because I intended it to be just that: mere *examples* of usage. I wanted people to write down what they wanted from scratch, using the built-in mechanisms to default missing fields to make that ergonomic.
2. `pkgsCross` was added, which became very popular, but IMO is done totally wrong: only `release.nix` should be enumerating/tabulating known-good configurations. Nixpkgs itself should only know about the current configuration. Making `pkgsCross` part of Nixpkgs such that other packages can refer to it is incorrect.

I get that in the absense of clear signals, things can become de-facto stable in ways that no one planned, but if are going to take steps because this stuff has ossified, we should clean up a few other things to reflect that:

1. Don't call a stable thing "examples"
2. *maybe* try to move this stuff out of `lib` as it is far more Nixpkgs-specific than the rest of `lib` (that was my mistake all long)
3. *maybe* deprecate `pkgsCross` and make a different thing for accessing pre-packaged package sets.

BTW in the past, I and others did change things in `example.nix` quite willy nilly, as old kludges could be removed. Maybe the era on that has closed, but I thought i should mention it.
