From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 03 Jan 2023 13:49:35 +0000
Message-ID: <205190.c1369791108@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1369791108
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Most of these have been addressed before:

>   * It's not obvious that we need this in the standard library.

Agreed, it's not obvious, but it is needed for things like [source combinators](https://github.com/NixOS/nixpkgs/pull/112083) which needs to handle subpaths. We plan to add `lib.path.append` in the next iteration, which is just like `<path> + ("/" + <string>)` but safer, this depends on `lib.path.subpath.isValid`. In another iteration we plan to have something like `lib.path.relativeTo` which removes an absolute prefix from a path, returning the relative subpath that's left, this depends on `lib.path.subpath.normalise`. Getting the semantics of the base functionality correct is very important.

>   * Performance: Nix is not a suitable language for this kind of library - string manipulation is slow and inefficient. It would be very bad for evaluation speed / memory usage if `subpath.normalise` is used widely.

Was already addressed twice, in https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1335221962 and https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1348240469

>   * It imposes path semantics that may be different from Nix's. It's not helpful for Nix users if Nix and Nixpkgs have different notions of how paths behave. If there are problems with Nix's path type, it should be addressed in Nix.

This was partly addressed [here](https://github.com/NixOS/nix/issues/7335#issuecomment-1344304398), but is also addressed [in the merged design document](https://github.com/NixOS/nixpkgs/tree/0aad1c51821e04e670bebbc2324c41d1e5bbf5fa/lib/path#path-library).

>   * It makes learning the language harder, since it introduces concepts like "subpaths" that don't appear in the Nix reference manual.

Subpaths aren't part of the language, it's just a nixpkgs concept.

>   * It should have been done as a flake initially, since by putting it in the standard library we're stuck with it for a long time.

Already addressed [here](https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1348240469) and [here](https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1349597729)
