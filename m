From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Wed, 21 Apr 2021 08:24:37 +0000
Message-ID: <119731.rc617307879@nixpkgs.nixlore.dev>
In-Reply-To: <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r617307879
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,27 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
> [...]
>  :::
>  
> -An attribute set with as values tests. A test is a derivation, which builds successfully when the test passes, and fails to build otherwise. A derivation that is a test needs to have `meta.timeout` defined.
> +An attribute set with tests as values. A test is a derivation that builds when the test passes and fails to build otherwise.
> +
> +#### Regular tests
> +
> +Tests that are part of the source package are often executed in the `installCheckPhase`. Prefer `passthru.tests` for tests that are introduced in nixpkgs because `installCheckPhase` adds overhead to each build and we can run `passthru.tests` independently.

Sorry for reacting a bit late, life is busy ;). I think it would be good to have two motivations here: (1) too much overhead, and (2) where one really wants to test the derivation as a dependency. The problem with `installCheckPhase` is that it runs within the environment of the derivation, so it may not catch missing dependencies, missing files, etc.

To give an example, suppose that a library A should have library B in its `propagatedBuildInputs` (because A includes B in its headers) , but it is in the `buildInputs`. You wouldn't detect this with `installCheckPhase`, since it gets the B's environment through `buildInputs`. However, a passthru test that builds against the A would catch the missing propagated build input, since it is not built in the original environment of the derivation.

It is true that downstream users of A could also break due to such an error. However, downstream users break for all kinds of reasons, or the maintainer may have added B through `buildInputs` in addition to A, though it should actually have been propagated from A. (I have seen such bugs every now and then, because we currently do not check for them.)
