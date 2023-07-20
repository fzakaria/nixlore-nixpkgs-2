From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `lib.trivial.orElse`, and tests for `lib.trivial.mapNullable`
Date: Thu, 20 Jul 2023 17:02:21 +0000
Message-ID: <244222.c1644277571@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222#issuecomment-1644277571
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - fromNullable: [Matching Haskell](https://hackage.haskell.org/package/base-4.18.0.0/docs/Data-Maybe.html#v:fromMaybe)

That's funny.

First thing I did before starting on this PR, was to search hoogle with the type signature to make the names match, and I found [`orElse`](https://hackage.haskell.org/package/ghc-9.6.1/docs/GHC-Data-Maybe.html#v:orElse). But I went ahead without reading its description, which states that it's actually the flipped version of `fromMaybe`.

FWIW I've seen [Java's `Optional`](https://docs.oracle.com/javase/8/docs/api/java/util/Optional.html#orElse-T-), [Scala's `Option`](https://www.scala-lang.org/api/2.12.1/scala/Option.html) also calls it `orElse` and `getOrElse`. I feel like the name flows well in the pipe example, but the naming doesn't really bother me that much. Open to change it.
