From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Tue, 08 Aug 2023 23:10:34 +0000
Message-ID: <247490.c1670431526@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1670431526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am OK with the general direction of the compromise, but there is something that needs to be cleared up:
> 
>     1. I called that file `examples.nix` because I intended it to be just that: mere _examples_ of usage. I wanted people to write down what they wanted from scratch, using the built-in mechanisms to default missing fields to make that ergonomic.
> 
>     2. `pkgsCross` was added, which became very popular, but IMO is done totally wrong: only `release.nix` should be enumerating/tabulating known-good configurations. Nixpkgs itself should only know about the current configuration. Making `pkgsCross` part of Nixpkgs such that other packages can refer to it is incorrect.

**I very strongly agree with all of this.**

If we had a way to accomplish the "memoisation" that `pkgsCross` provides, I would immediately start working on a PR to delete `examples.nix`.  If somebody figures out how to memoize the cross-compiled packagesets without `pkgsCross`, let me know.
